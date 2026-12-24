' EXPECT: trap
' A { that does not end is a precondition violation
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "open {"
	std.io.println( format, 1 )
	return 0
endfunction
