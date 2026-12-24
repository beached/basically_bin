' EXPECT: error Cannot change a while view v is active
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var v = a.view( )
	a.append( 4 )
	std.io.println( "{}", v.size( ) )
	return 0
endfunction
