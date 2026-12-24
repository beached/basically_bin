' EXPECT: exit 0
' OUTPUT: 31
' OUTPUT: 2
' OUTPUT: bad 0 compares 1090368
' Constants, members, and the worst case for a quicksort
function Sorted( ) as Int64[]
	var a = { 3, 1, 2 }
	a.sort( function( x, y ) x > y )
	return a
endfunction

const best = Sorted( )
const words = { "b", "a" }
class Holder
	var items as Int64[]

	function Order( )
		items.sort( )
	endfunction
endclass

function Main( ) as Int32
	std.io.println( "{}{}", best[0], words.find( "a" ) )
	var h = Holder( )
	h.items = { 2, 1 }
	h.Order( )
	h.items.sort( function( a, b ) b < a )
	std.io.println( h.items[0] as String )
	' McIlroy's adversary: decides values so that the middle one is always bad
	const n = 20000
	const gas = 1000000
	var val = Int64[n]( gas )
	var order = Int64[n]
	for i = 0 to n
		order[i] = i
	next
	var solid = 0
	var candidate = 0
	var count = 0
	order.unstable_sort( function( x as Int64, y as Int64 )
		count = count + 1
		if val[x] = gas and val[y] = gas then
			if x = candidate then
				val[x] = solid
			else
				val[y] = solid
			endif
			solid = solid + 1
		endif
		if val[x] = gas then
			candidate = x
		elseif val[y] = gas then
			candidate = y
		endif
		return val[x] < val[y]
	endfunction )
	var bad = 0
	for i = 1 to n
		if val[order[i]] < val[order[i - 1]] then
			bad = bad + 1
		endif
	next
	std.io.println( "bad {} compares {}", bad, count )
	return 0
endfunction
