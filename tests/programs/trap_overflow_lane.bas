' EXPECT: trap
' FLAGS: -ftrapv
' Any lane that does not fit
function Main( ) as Int32
	var v = std.simd.Int32x4( 1, 2, 3, Int32.Max )
	std.io.println( v + 1 )
	return 0
endfunction
