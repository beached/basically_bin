' EXPECT: error Cannot pass a view of a to a call that also changes it
function Mutate( v as View( of Int64[] ), arr as Int64[] mutable ) as Int64
	arr.append( 99 )
	return v[0]
endfunction

function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	std.io.println( "{}", Mutate( a.view( 0, 2 ), a ) )
	return 0
endfunction
