' EXPECT: error as_signed needs an unsigned integer, not a Int64
function Main( args as String[] ) as Int32
	var n = 1
	std.io.println( n.as_signed( ) )
	return 0
endfunction
