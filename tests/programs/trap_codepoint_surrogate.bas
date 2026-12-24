' EXPECT: trap
' A surrogate is not a Unicode scalar value, so it is not a CodePoint
function Main( ) as Int32
	var n = &HD800
	var cp = n as CodePoint
	_ = cp
	return 0
endfunction
