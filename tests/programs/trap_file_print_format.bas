' EXPECT: trap
' A format made when the program runs is checked then, and a mistake in it is a
' precondition violation
function Main( ) as Int32
	var f = std.io.open_write( "/dev/null" )
	var format = "{} "
	format.append( "{}" )
	f.println( format, 1 )
	return 0
endfunction
