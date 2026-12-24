' EXPECT: error Argument 1 of Grow is an element of an array that argument 2 also passes to a MUTABLE parameter
' The element would refer into storage that moves when the array grows
function Grow( x as Int64 mutable, xs as Int64[] mutable )
	xs.append( 1 )
	x = 2
endfunction

function Main( args as String[] ) as Int32
	var a = {1}
	Grow( a[0], a )
	return 0
endfunction
