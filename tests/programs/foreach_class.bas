' EXPECT: exit 0
' FOREACH over a CLASS with size( ) and OPERATOR [].  The element is
' read-only unless the class has the matching OPERATOR []=
class Counter
	var n = Int64( 0 )

	function Bump( )
		n = n + 1
	endfunction
endclass

class Counters
	private var items as Counter[]

	function Counters( count as Int64 )
		items.resize( count )
	endfunction

	function size( ) as Int64
		return items.size( )
	endfunction

	operator []( index as Int64 ) as Counter
		return items[index]
	endoperator

	operator []=( index as Int64, value as Counter )
		items[index] = value
	endoperator
endclass

' Elements that are computed: there is nothing to change
class Range
	var first = Int64( 0 )
	var count = Int64( 0 )

	function Range( f as Int64, c as Int64 )
		first = f
		count = c
	endfunction

	function size( ) as Int64
		return count
	endfunction

	operator []( index as Int64 ) as Int64
		return first + index
	endoperator
endclass

function Total( r as Range ) as Int64
	var total = 0
	foreach v in r
		total = total + v
	next
	return total
endfunction

function Main( ) as Int32
	if Total( Range( 1, 4 ) ) <> 10 then
		return 1
	endif
	var total = 0
	foreach v in Range( 10, 2 )
		if v = 11 then
			break
		endif
		total = total + v
	next
	if total <> 10 then
		return 2
	endif
	var cs = Counters( 3 )
	foreach c in cs
		c.Bump( )
		c.n = c.n * 10
	next
	total = 0
	foreach c in cs
		total = total + c.n
	next
	if total <> 30 then
		return 3
	endif
	return 0
endfunction
