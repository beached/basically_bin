' EXPECT: error std.simd.Float32x4( ) takes a value for each of its 4 lanes, one value for all of them, or an array and an index; it was given 2 values
function Main( args as String[] ) as Int32
	var v = std.simd.Float32x4( 1.0, 2.0 )
	return 0
endfunction
