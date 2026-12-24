' EXPECT: trap
' FLAGS: -ftrapv
' One lane that does not fit is enough
function Main( ) as Int32
	var v = std.simd.Int8x4( 1, 2, -128, 4 )
	std.io.println( v.abs( ) )
	return 0
endfunction
