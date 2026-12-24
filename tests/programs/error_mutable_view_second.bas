' EXPECT: error Cannot access a while mutable view mv is active
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var mv = a.mutable_view( )
	var mv2 = a.mutable_view( )
	std.io.println( "{} {}", mv[0], mv2[0] )
	return 0
endfunction
