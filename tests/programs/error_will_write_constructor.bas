' EXPECT: error must immediately follow VAR
function Main( args as String[] ) as Int32
	var a = Int64[3]( 7 )
	std.optimization.will_write_promise( a, 0, 2 )
	return 0
endfunction
