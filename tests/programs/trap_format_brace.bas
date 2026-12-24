' EXPECT: trap
' A } on its own is a precondition violation
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "} {}"
	std.io.println( format, 1 )
	return 0
endfunction
