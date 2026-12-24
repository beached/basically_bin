' EXPECT: trap
' AS checks every lane: 300 does not fit in a UInt8
function Main( ) as Int32
	var wide = std.simd.Int32x4( 1, 2, 300, 4 )
	var narrow = wide as std.simd.UInt8x4
	return narrow[0] as Int32
endfunction
