' EXPECT: error The destructor of CLASS Closer can throw ErrorType, but a destructor cannot throw, as it runs while an error leaves.  Catch it inside
class Closer
	function ~Closer( )
		throw ErrorType( "close failed" )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var c as Closer
	return 0
endfunction
