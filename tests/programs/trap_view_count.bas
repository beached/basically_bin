' EXPECT: trap
unsafe function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	std.io.println( std.sys.view( a, 3 )[0] )
	return 0
endfunction
