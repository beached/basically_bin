' EXPECT: exit 0
' OUTPUT: (1.5, -2.25, 0.0, 1024.0)
' OUTPUT: (1.5, -2.25, 0.0, 1024.0)
' OUTPUT: 0.10000000149011612 0.1
' Vectors of floating point convert to wider and to narrower lanes
alias simd = std.simd

function Main( ) as Int32
	var narrow = simd.Float32x4( 1.5, -2.25, 0.0, 1024.0 )
	var wide = narrow as simd.Float64x4
	std.io.println( "{}", wide )
	std.io.println( "{}", wide as simd.Float32x4 )

	' Narrowing rounds, and widening keeps the rounded value
	var tenth = simd.Float64x2( 0.1 ) as simd.Float32x2
	std.io.println( "{} {}", ( tenth as simd.Float64x2 )[0], tenth[0] )
	return 0
endfunction
