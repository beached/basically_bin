' EXPECT: trap
' Loading lanes from an array needs every element to exist
function Main( ) as Int32
	var values = { 1, 2, 3, 4, 5 } as Int32[]
	var v = std.simd.Int32x4( values, 2 )
	return v[0]
endfunction
