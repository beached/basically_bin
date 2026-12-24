' EXPECT: error In FUNCTION F with T = Int64
function F( of T )( a as T ) as T
	return a.Nope( )
endfunction

function Main( args as String[] ) as Int32
	return F( 3 )
endfunction
