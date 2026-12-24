' EXPECT: trap
' FLAGS: -ftrapv
' With -ftrapv, a power that does not fit is a precondition violation
function Main( ) as Int32
	var n = 10
	std.io.println( n.pow( 19 ) )
	return 0
endfunction
