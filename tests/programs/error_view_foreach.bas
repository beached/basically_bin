' EXPECT: error The FOREACH element x is part of what std.sys.view refers to, which can only be read
unsafe function Main( args as String[] ) as Int32
	var a = { 1, 2 } as Int64[]
	foreach x in std.sys.view( a, 2 )
		x = 5
	next
	return 0
endfunction
