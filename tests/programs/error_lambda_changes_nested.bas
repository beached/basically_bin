' EXPECT: error The lambda at line 28 changes h while first uses it
class Holder
	private var items as String[]

	function add( text as String )
		items.append( text )
	endfunction

	function first( of F )( work as F )
		work( items[0] )
	endfunction

	function each( of F )( work as F )
		foreach i in items
			work( i )
		next
	endfunction

	function first_changing( of F )( work as F )
		work( items[0] )
		items.append( "y" )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var h as Holder
	h.add( "a text that is on the heap " + args.size( ) as String )
	var f = function( )
		for i = 0 to 1000
			h.add( "x" )
		next
	endfunction
	h.first( function( v )
		f( )
		std.io.println( "{}", v )
	endfunction )
	return 0
endfunction
