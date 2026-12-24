' EXPECT: trap
' FLAGS: -ftrapv
' With -ftrapv, * of what does not fit is a precondition violation
function Main( ) as Int32
	var n = Int64.Max
	std.io.println( n * 2 )
	return 0
endfunction
