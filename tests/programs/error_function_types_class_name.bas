' EXPECT: error T is already the name of one of the CLASS's types
class S( of T )
	var x as T

	function G( of T )( a as T ) as T
		return a
	endfunction
endclass

function Main( args as String[] ) as Int32
	var s as S( of Int32 )
	return s.G( 1 )
endfunction
