' EXPECT: exit 0
' OUTPUT: 42
' OUTPUT: 42
' OUTPUT: true
' OUTPUT: true
' OUTPUT: true
' OUTPUT: true 7
' ASM statements.  Each target has its own assembly, chosen by an IF on
' std.target.arch, so only the branch for the target is compiled
unsafe function Add( a as Int32, b as Int32 ) as Int32
	var sum = 0 as Int32
	if std.target.arch = "x86_64" then
		' The input tied to output 0 starts in its register
		asm "addl $2, $0" outputs( sum = "=r" ) inputs( "0" = a, "r" = b ) clobbers( "cc" )
	elseif std.target.arch = "aarch64" then
		asm "add $0, $1, $2" outputs( sum = "=r" ) inputs( "r" = a, "r" = b )
	endif
	return sum
endfunction

' Two instructions, and an output that is changed in place
unsafe function Twice( value as Int64 ) as Int64
	var result = value
	if std.target.arch = "x86_64" then
		asm "movq $1, $0\n\taddq $0, $0" outputs( result = "=&r" ) inputs( "r" = value ) clobbers( "cc" )
	elseif std.target.arch = "aarch64" then
		asm "add $0, $1, $1" outputs( result = "=r" ) inputs( "r" = value )
	endif
	return result
endfunction

' The time stamp counter, in two named registers
unsafe function Ticks( ) as UInt64
	if std.target.arch = "x86_64" then
	    var low = 0 as UInt32
	    var high = 0 as UInt32
		asm "rdtsc" outputs( low = "={eax}", high = "={edx}" )
	    return ( high as UInt64 << 32 ) | low as UInt64
	elseif std.target.arch = "aarch64" then
		var ticks = 0 as UInt64
		asm "mrs $0, cntvct_el0" outputs( ticks = "=r" )
		return ticks
	endif
	return 0
endfunction

' A Boolean and a Handle as operands
unsafe function Same( h as Handle ) as Boolean
	var copied as Handle
	var flag = false
	if std.target.arch = "x86_64" then
		asm "movq $2, $0\n\tmovb $$1, $1" outputs( copied = "=&r", flag = "=r" ) inputs( "r" = h )
	elseif std.target.arch = "aarch64" then
		asm "mov $0, $2\n\tmov $1, #1" outputs( copied = "=&r", flag = "=r" ) inputs( "r" = h )
	endif
	return flag and std.sys.address( copied ) = std.sys.address( h )
endfunction

' No outputs: a fence, which only orders memory
unsafe function Fence( ) as Int32
	if std.target.arch = "x86_64" then
		asm "mfence"
	elseif std.target.arch = "aarch64" then
		asm "dmb ish"
	endif
	return 7
endfunction

unsafe function Main( ) as Int32
	std.io.println( Add( 40, 2 ) as String )
	std.io.println( Twice( 21 ) as String )
	var first = Ticks( )
	var second = Ticks( )
	std.io.println( ( second >= first and first > 0 ) as String )
	std.io.println( Same( std.sys.to_handle( 4096 ) ) as String )
	std.io.println( ( Add( -5, 5 ) = 0 ) as String )
	std.io.println( "{} {}", Same( std.sys.to_handle( 64 ) ), Fence( ) )
	return 0
endfunction
