' EXPECT: error must be a standalone statement
function Main( args as String[] ) as Int32
	var a = Int64[5]( 3 )
	(std.optimization.will_write_promise( a, 1, 2 ))
	return 0
endfunction
