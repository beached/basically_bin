' EXPECT: error In FUNCTION Main: FUNCTION Zero needs T.Element, which Point does not have
class Point
	var x = 1
endclass

function Zero( T as Type const ) as T.Element
	return T.Element( )
endfunction

function Main( args as String[] ) as Int32
	std.io.println( Zero( Point ) )
	return 0
endfunction
