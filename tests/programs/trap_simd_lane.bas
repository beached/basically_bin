' EXPECT: trap
' A lane number worked out when the program runs is checked then
function Main( ) as Int32
	var v = std.simd.Int32x4( 1, 2, 3, 4 )
	var lane = 4
	return v[lane]
endfunction
