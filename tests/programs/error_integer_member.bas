' EXPECT: error Int64 has no member function plus
function Main( args as String[] ) as Int32
	var n = 5
	std.io.println( n.plus( 1 ) )
	return 0
endfunction
