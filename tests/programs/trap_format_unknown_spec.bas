' EXPECT: trap
' A spec that is not one is a precondition violation
function Main( ) as Int32
	' A variable, so that it is checked when the program runs
	var format = "{:z}"
	std.io.println( format, 5 )
	return 0
endfunction
