' EXPECT: error An array cannot hold a View or a lambda that captures one
function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	var views = { a.view( ) }
	std.io.println( "{}", views.size( ) )
	return 0
endfunction
