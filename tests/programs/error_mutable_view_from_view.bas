' EXPECT: error Cannot make a MutableView from a read-only View
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var v = a.view( )
	var mv = v.mutable_view( )
	std.io.println( "{}", mv[0] )
	return 0
endfunction
