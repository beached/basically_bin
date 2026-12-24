' EXPECT: error Calling std.sys.view is an unsafe operation
function Main( args as String[] ) as Int32
	var a = { 1, 2 } as Int64[]
	std.io.println( std.sys.view( a, 2 )[0] )
	return 0
endfunction
