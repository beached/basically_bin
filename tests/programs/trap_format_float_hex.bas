' EXPECT: trap
' A float has no hexadecimal
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "{:x}"
	std.io.println( format, 1.5 )
	return 0
endfunction
