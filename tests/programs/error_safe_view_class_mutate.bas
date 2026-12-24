' EXPECT: error Cannot change a while view p is active
class Parser
	var input as View( of Int64[] )

	function Parser( v as View( of Int64[] ) )
		input = v
	endfunction
endclass

function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	var p = Parser( a.view( ) )
	a.append( 4 )
	std.io.println( "{}", p.input.size( ) )
	return 0
endfunction
