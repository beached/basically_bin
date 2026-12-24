' EXPECT: error cannot be worked out from a call's arguments
function F( of T )( ) as T
	return T( )
endfunction

function Main( args as String[] ) as Int32
	return 0
endfunction
