' EXPECT: error it reached a precondition violation (int.overflow)
' FLAGS: -O2 -fwrapv
' A constant is the same however the program is compiled, so it cannot overflow
const over = Int32.Max + Int32( 1 )

function Main( args as String[] ) as Int32
	std.io.println( over )
	return 0
endfunction
