' EXPECT: trap
' WARNING: the program always stops at a precondition violation
' FLAGS: -O2
function Main( ) as Int32
	var a = {1, 2, 3}
	var n = 7
	return a[n] as Int32
endfunction
