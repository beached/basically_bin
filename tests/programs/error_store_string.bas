' EXPECT: error takes a Handle, and a number
unsafe function Main( args as String[] ) as Int32
	var a = { 1, 2 } as Int64[]
	std.sys.store( std.sys.to_handle( 0 ), "x" )
	return 0
endfunction
