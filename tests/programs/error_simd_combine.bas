' EXPECT: error Cannot combine std.simd.Float32x4 + std.simd.Float64x4
' Vectors combine only with their own type, as there is no implicit widening
' between them
function Main( args as String[] ) as Int32
	var v = std.simd.Float32x4( 1.0 ) + std.simd.Float64x4( 1.0 )
	return 0
endfunction
