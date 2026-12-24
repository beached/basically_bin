' EXPECT: error cannot refer to b, which ends before it
function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	var v = a.view( )
	scope
		var b = { 3, 4 } as Int64[]
		v = b.view( )
	endscope
	std.io.println( "{}", v[0] )
	return 0
endfunction
