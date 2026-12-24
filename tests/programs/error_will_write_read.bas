' EXPECT: error A will_write_promise bound
function Main( args as String[] ) as Int32
	var a = Int64[3]
	std.optimization.will_write_promise( a, 0, a[0] )
	return 0
endfunction
