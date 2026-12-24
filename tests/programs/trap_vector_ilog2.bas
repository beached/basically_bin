' EXPECT: trap
' One lane that is 0 is enough
function Main( ) as Int32
	var v = std.simd.Int32x4( 1, 2, 0, 4 )
	std.io.println( v.ilog2( ) )
	return 0
endfunction
