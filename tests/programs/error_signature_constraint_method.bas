' EXPECT: error FUNCTION first needs T.Element, which Point does not have
class Point
	var x = 1
endclass

class Holder( of T )
	function first( ) as T.Element
		return T.Element( )
	endfunction
endclass

function Main( args as String[] ) as Int32
	std.io.println( Holder( of Point )( ).first( ) )
	return 0
endfunction
