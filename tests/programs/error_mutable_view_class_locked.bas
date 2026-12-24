' EXPECT: error Cannot access a while mutable view w is active
class Writer
	var buf as MutableView( of Int64[] )

	function Writer( v as MutableView( of Int64[] ) )
		buf = v
	endfunction
endclass

function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var w = Writer( a.mutable_view( ) )
	std.io.println( "{} {}", a[0], w.buf[0] )
	return 0
endfunction
