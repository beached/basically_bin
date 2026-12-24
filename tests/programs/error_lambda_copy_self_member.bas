' EXPECT: error The lambda at line 7 cannot be copied or returned, as it changes n, which is a member of self
' A copy of a lambda has its own copies of self's members, which it can only read
class C
	var n = 0

	function Make( )
		return function( ) n = n + 1
	endfunction
endclass

function Main( args as String[] ) as Int32
	var c = C( )
	var f = c.Make( )
	return 0
endfunction
