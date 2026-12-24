' EXPECT: exit 0
' OUTPUT: 6.0 24.0
' A parameter of a DECLAREd function can have a value for calls that leave it
' out, as a FUNCTION's can
declare function ldexp lib "m" ( x as Float64, exponent as Int32 = 1 ) as Float64

unsafe function Main( ) as Int32
	std.io.println( "{} {}", ldexp( 3.0 ), ldexp( 3.0, 3 ) )
	return 0
endfunction
