' EXPECT: trap
function Main( ) as Int32
	var units = "abc".code_units( )
	std.io.println( "{}", units.matches_at( 4, "" ) )
	return 0
endfunction
