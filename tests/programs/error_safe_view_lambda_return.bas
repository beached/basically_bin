' EXPECT: error A View or a value that holds one cannot be returned from a function
function Bad( a as Int64[] )
	var v = a.view( )
	return function( ) v[0]
endfunction

function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	var f = Bad( a )
	std.io.println( "{}", f( ) )
	return 0
endfunction
