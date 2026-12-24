' EXPECT: error try_add needs a number, not the vector
function Main( args as String[] ) as Int32
	var v = std.simd.Int32x4( 1 )
	std.io.println( v.try_add( v ).has_value( ) )
	return 0
endfunction
