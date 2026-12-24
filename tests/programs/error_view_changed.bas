' EXPECT: error reverse would change what std.sys.view refers to
unsafe function Main( args as String[] ) as Int32
	var a = { 1, 2 } as Int64[]
	std.sys.view( a, 2 ).reverse( )
	return 0
endfunction
