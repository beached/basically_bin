' EXPECT: error A View or a value that holds one cannot be returned from a function
function Bad( a as Int64[] ) as View( of Int64[] )
	return a.view( )
endfunction

function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	_ = Bad( a )
	return 0
endfunction
