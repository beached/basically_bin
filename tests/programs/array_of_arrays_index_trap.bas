' EXPECT: trap
' Each index is checked
function Main( ) as Int32
	var a = { { 1 }, { 2, 3 } }
	return a[0][1] as Int32
endfunction
