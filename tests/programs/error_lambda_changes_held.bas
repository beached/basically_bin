' EXPECT: error The lambda at line 40 changes h while first uses it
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

class Wrapped( of F )
	var work as F[]

	function Wrapped( work as F )
		self.work.append( work )
	endfunction

	operator ()( v as String )
		work[0]( v )
	endoperator
endclass

function Main( args as String[] ) as Int32
	var h as Holder
	h.add( "a text that is on the heap " + args.size( ) as String )
	var f = function( v as String )
		for i = 0 to 1000
			h.add( "x" )
		next
		std.io.println( "{}", v )
	endfunction
	h.first( Wrapped( of std.refl.typeof( f ) )( f ) )
	return 0
endfunction
