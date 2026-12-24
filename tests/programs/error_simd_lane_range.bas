' EXPECT: error Lane 4 is out of range: a std.simd.Float32x4 has lanes 0 to 3
function Main( args as String[] ) as Int32
	var v = std.simd.Float32x4( 1.0 )
	var x = v[4]
	return 0
endfunction
