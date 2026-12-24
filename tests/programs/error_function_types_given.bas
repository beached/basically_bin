' EXPECT: error so they are not given: F( ... )
function F( of T )( a as T ) as T
	return a
endfunction

function Main( args as String[] ) as Int32
	return F( of Int32 )( 3 )
endfunction
