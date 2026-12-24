' EXPECT: error The lambda at line 8 changes a while Apply uses it
function Apply( of T, F )( h as T mutable, work as F )
	h.sort( work )
endfunction

function Main( args as String[] ) as Int32
	var a = { "b", "a", "c" } as String[]
	Apply( a, function( x, y )
		a.append( "x" )
		return x < y
	endfunction )
	return 0
endfunction
