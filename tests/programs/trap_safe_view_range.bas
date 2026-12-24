' EXPECT: trap
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var v = a.view( 10 )
	std.io.println( "{}", v.size( ) )
	return 0
endfunction
