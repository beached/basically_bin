' EXPECT: trap
' An index past the last argument is a precondition violation
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "{0} {1}"
	std.io.println( format, 1 )
	return 0
endfunction
