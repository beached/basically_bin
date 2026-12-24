' EXPECT: error needs a vector of 4 integers, not a std.simd.Int32x2
function Main( args as String[] ) as Int32
	var v = std.simd.Int32x2( 1 )
	std.io.println( std.simd.Int8x4.from_wrapped( v ) )
	return 0
endfunction
