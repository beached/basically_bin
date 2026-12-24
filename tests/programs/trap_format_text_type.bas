' EXPECT: trap
' x, X, o and b are for integers
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "{:x}"
	std.io.println( format, "text" )
	return 0
endfunction
