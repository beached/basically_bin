' EXPECT: error add_wrapped() of a Int64 takes 1 argument, not 2
function Main( args as String[] ) as Int32
	var n = 5
	std.io.println( n.add_wrapped( 1, 2 ) )
	return 0
endfunction
