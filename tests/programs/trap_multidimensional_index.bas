' EXPECT: trap
' In range of the elements, but not of its dimension
function Main( ) as Int32
	var m = Int64[3, 4]
	return m[0, 3 + m.size( 1 ) / 4] as Int32
endfunction
