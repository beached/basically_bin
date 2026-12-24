' EXPECT: trap
' Only ASCII, as é is more than one unit
function Main( ) as Int32
	var units = "abc".code_units( )
	std.io.println( "{}", units.find_any( ",é" ) )
	return 0
endfunction
