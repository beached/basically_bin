' EXPECT: error Cannot change a while view v is active
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var mutate = function( )
		a.append( 99 )
	endfunction
	var v = a.view( )
	mutate( )
	std.io.println( "{}", v[0] )
	return 0
endfunction
