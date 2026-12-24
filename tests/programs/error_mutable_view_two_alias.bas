' EXPECT: error Cannot pass two mutable views of a in the same call
function Pair( v1 as MutableView( of Int64[] ), v2 as MutableView( of Int64[] ) )
	v1[0] = 10
	v2[0] = 20
endfunction

function Main( ) as Int32
	var a = { 1, 2, 3, 4 } as Int64[]
	Pair( a.mutable_view( 0, 2 ), a.mutable_view( 2, 2 ) )
	return 0
endfunction
