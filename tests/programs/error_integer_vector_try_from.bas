' EXPECT: error try_from is a function of integers, not of the vector
function Main( args as String[] ) as Int32
	var v = std.simd.Int32x4( 1 )
	std.io.println( std.simd.Int8x4.try_from( v ).has_value( ) )
	return 0
endfunction
