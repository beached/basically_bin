' EXPECT: error Cannot pass a mutable view and another view of a in the same call
function Pair( mv as MutableView( of Int64[] ), v as View( of Int64[] ) ) as Int64
	mv[0] = 9
	return v[0]
endfunction

function Main( ) as Int32
	var a = { 1, 2, 3, 4 } as Int64[]
	std.io.println( "{}", Pair( a.mutable_view( 0, 2 ), a.view( 2, 2 ) ) )
	return 0
endfunction
