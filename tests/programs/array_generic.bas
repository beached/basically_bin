' EXPECT: exit 0
' Arrays in generic functions: each instance has the element type of its
' argument
function Sum( xs )
	var total = xs[0]
	for i = 1 to xs.size( )
		total = total + xs[i]
	next
	return total
endfunction

function Pair( a, b )
	return {a, b}
endfunction

function Main( ) as Int32
	if Sum( {1, 2, 3} ) <> 6 or Sum( {1.5, 2.5} ) <> 4.0 then
		return 1
	endif
	var p = Pair( Int32( 3 ), Int32( 4 ) )
	if not( p is Int32[] ) or Sum( p ) <> Int32( 7 ) then
		return 2
	endif
	return 0
endfunction
