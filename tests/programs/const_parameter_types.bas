' EXPECT: exit 0
' OUTPUT: Int8 Float32 5 0.1
' OUTPUT: Int8 Float32 -5 0.5
' OUTPUT: 18446744073709551615 known
' OUTPUT: 18446744073709551615 known
' OUTPUT: 4 6
' A CONST parameter's value has the parameter's type, and can be any value of it
function Small( ) as Int8
	return 5
endfunction

function Tenth( ) as Float32
	return 0.1 as Float32
endfunction

function Most( ) as UInt64
	return UInt64.Max
endfunction

function Describe( n as Int8 const, f as Float32 const ) as String
	if std.refl.can_evaluate( n ) and std.refl.can_evaluate( f ) then
		const m = n
		const g = f
		return std.format( "{} {} {} {}", std.refl.typename( m ), std.refl.typename( g ), m, g )
	endif
	return "running"
endfunction

function Show( n as UInt64 const ) as String
	if std.refl.can_evaluate( n ) then
		return n as String + " known"
	endif
	return n as String + " running"
endfunction

const size = Int32( 4 )

function Main( ) as Int32
	std.io.println( Describe( Small( ), Tenth( ) ) )
	std.io.println( Describe( -5, 0.5 ) )
	std.io.println( Show( 18446744073709551615 ) )
	std.io.println( Show( Most( ) ) )
	' Type( x ) of a constant is a constant too
	var a as Int64[const Int64( 4 )]
	var b as Int64[const size + 2]
	std.io.println( "{} {}", a.size( ), b.size( ) )
	return 0
endfunction
