' EXPECT: trap
' A negative number of elements is a precondition violation
function Main( ) as Int32
	var n = -2
	var a = Int32[n]
	_ = a
	return 0
endfunction
