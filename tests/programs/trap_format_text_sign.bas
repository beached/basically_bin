' EXPECT: trap
' + is for numbers
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "{:+}"
	std.io.println( format, "text" )
	return 0
endfunction
