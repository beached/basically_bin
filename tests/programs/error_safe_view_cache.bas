' EXPECT: error Cannot make a View of a CACHE VAR
class Cached
	private cache var items as Int64[]

	function Cached( )
		items = { 1, 2, 3 }
	endfunction

	function bad( ) as Int64
		var v = items.view( )
		return v[0]
	endfunction
endclass

function Main( ) as Int32
	var c = Cached( )
	std.io.println( "{}", c.bad( ) )
	return 0
endfunction
