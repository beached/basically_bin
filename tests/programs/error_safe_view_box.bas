' EXPECT: error std.Box cannot hold a View or a non-escaping value
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var b = std.Box( of View( of Int64[] ) )( a.view( ) )
	_ = b.has_value( )
	return 0
endfunction
