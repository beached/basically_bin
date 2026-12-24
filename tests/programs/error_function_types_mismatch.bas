' EXPECT: error Argument 1 of F is Int64, which does not match S( of T )
class S( of T )
	var x as T
endclass

function F( of T )( s as S( of T ) ) as T
	return s.x
endfunction

function Main( args as String[] ) as Int32
	return F( 3 )
endfunction
