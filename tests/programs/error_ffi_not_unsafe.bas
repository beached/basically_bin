' EXPECT: error abs is a LIB function.  Calling it is an unsafe operation, so it can only be done in an UNSAFE FUNCTION
declare function abs lib "c" ( n as Int32 ) as Int32

function Main( args as String[] ) as Int32
	return abs( -1 )
endfunction
