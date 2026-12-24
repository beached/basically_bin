' EXPECT: exit 0
' FOREACH: the element acts like group[N], so assigning to it changes the
' group, and the size is read before each iteration
class Counter
	var n = Int64( 0 )

	function Bump( )
		n = n + 1
	endfunction
endclass

function Total( xs as Int64[] ) as Int64
	var total = 0
	foreach x in xs
		total = total + x
	next
	return total
endfunction

function Bump( c as Counter mutable )
	c.Bump( )
endfunction

function Main( ) as Int32
	var a = {1, 2, 3, 4}
	if Total( a ) <> 10 then
		return 1
	endif
	foreach x in a
		x = x * 2
	next
	if Total( a ) <> 20 then
		return 2
	endif
	' A group that is not a variable is kept for the loop
	var sum = 0
	foreach x in {5, 6}
		sum = sum + x
	next
	foreach x in a.slice( 0, 2 )
		sum = sum + x
	next
	if sum <> 17 then
		return 3
	endif
	' BREAK and CONTINUE
	sum = 0
	foreach x in a
		if x = 4 then
			continue
		endif
		if x = 8 then
			break
		endif
		sum = sum + x
	next
	if sum <> 8 then
		return 4
	endif
	' Appended elements are visited
	var grow = {1}
	foreach x in grow
		if x < 5 then
			grow.append( x + 1 )
		endif
	next
	if grow.size( ) <> 5 then
		return 5
	endif
	' Methods and MUTABLE arguments change the element in the group
	var counters = Counter[3]
	foreach c in counters
		c.Bump( )
		Bump( c )
	next
	if counters[2].n <> 2 then
		return 6
	endif
	' Nested loops
	sum = 0
	foreach x in {1, 2}
		foreach y in {10, 20}
			sum = sum + x * y
		next
	next
	if sum <> 90 then
		return 7
	endif
	return 0
endfunction
