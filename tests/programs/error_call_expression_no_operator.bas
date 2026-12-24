' EXPECT: error A P cannot be called, as CLASS P has no OPERATOR ()
class P
	var a = 1
endclass

function Make( ) as P
	return P( )
endfunction

function Main( args as String[] ) as Int32
	Make( )( )
	return 0
endfunction
