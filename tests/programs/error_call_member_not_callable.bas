' EXPECT: error The member variable n has type Int64, which cannot be called
class H
	var n = 1
endclass

function Main( args as String[] ) as Int32
	var h = H( )
	return h.n( ) as Int32
endfunction
