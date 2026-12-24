' EXPECT: trap
' -129 does not fit an Int8, which AS checks when the program runs
function Main( ) as Int32
	var a = -129 as Int8
	_ = a
	return 0
endfunction
