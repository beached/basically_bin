' EXPECT: error The lambda at line 17 changes items while each uses it
class Holder
	private var items as String[]
	private var seen = 0

	function add( text as String )
		items.append( text )
	endfunction

	private function each( of F )( work as F )
		foreach i in items
			work( i )
		next
	endfunction

	function bad( )
		each( function( v )
			for i = 0 to 1000
				items.append( "x" )
			next
			std.io.println( "{}", v )
		endfunction )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var h as Holder
	h.add( "a text that is on the heap " + args.size( ) as String )
	h.bad( )
	return 0
endfunction
