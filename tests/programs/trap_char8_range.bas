' EXPECT: trap
' A Char8 holds 0 to 255
function Main( ) as Int32
	var n = 256
	var c = n as Char8
	_ = c
	return 0
endfunction
