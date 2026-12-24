' EXPECT: error The lambda at line 11 cannot be copied or returned, as it changes self
' A member function's name in a lambda calls it on the self the lambda captured
class C
	var n = 1

	function Bump( )
		n = n + 1
	endfunction

	function Make( )
		return function( ) Bump( )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var f = C( ).Make( )
	return 0
endfunction
