' EXPECT: error Cannot make a MutableView of a CONST value
const k = { 1, 2, 3 } as Int64[]

function Main( ) as Int32
	var mv = k.mutable_view( )
	std.io.println( "{}", mv[0] )
	return 0
endfunction
