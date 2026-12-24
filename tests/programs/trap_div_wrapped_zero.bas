' EXPECT: trap
' FLAGS: -fwrapv
' MESSAGE: trap_div_wrapped_zero.bas:8: division by zero in div_wrapped
' Dividing by zero has no wrapped result
function Main( ) as Int32
	var n = 5
	var by = 0
	std.io.println( n.div_wrapped( by ) )
	return 0
endfunction
