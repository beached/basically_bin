' EXPECT: error needs a one-dimensional array
function Main( args as String[] ) as Int32
	var a = String[3]
	std.optimization.will_write_promise( a, 0, 2 )
	return 0
endfunction
