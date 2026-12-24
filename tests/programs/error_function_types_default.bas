' EXPECT: error The type T of F cannot be worked out from these arguments
function F( of T )( a as T = 3 ) as Int32
	return 1
endfunction

function Main( args as String[] ) as Int32
	return F( )
endfunction
