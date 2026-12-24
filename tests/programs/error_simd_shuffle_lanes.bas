' EXPECT: error std.simd.shuffle gives a vector, so it takes a power of two lanes, at least 2 and at most 512 bits; 3 lanes of Float32 is not one
function Main( args as String[] ) as Int32
	var v = std.simd.Float32x4( 1.0 )
	var x = std.simd.shuffle( v, 0, 1, 2 )
	return 0
endfunction
