' EXPECT: exit 0
' A CACHE VAR remembers what can be worked out again.  Changing it does not
' change its object, so a function that only changes caches works on a value
' it cannot otherwise change, and does not make a parameter a copy
class Numbers
	private var items as Int64[]
	private cache var total = Int64( 0 )
	private cache var known = false
	var computed = Int64( 0 )

	function Add( n as Int64 )
		items.append( n )
		known = false
	endfunction

	' Changes only caches, so it does not change the object
	function Total( ) as Int64
		if not known then
			var sum = 0
			foreach n in items
				sum = sum + n
			next
			total = sum
			known = true
		endif
		return total
	endfunction

	function Known( ) as Boolean
		return known
	endfunction
endclass

' Its elements are read-only, as it has no OPERATOR []=
class Shelf
	var stored as Numbers

	function size( ) as Int64
		return 1
	endfunction

	operator []( _ as Int64 ) as Numbers
		return stored
	endoperator
endclass

' A read-only parameter: Total( ) does not change it, so it is not copied and
' the cache is kept by the caller's object
function Sum( ns as Numbers ) as Int64
	return ns.Total( )
endfunction

function Main( ) as Int32
	var ns as Numbers
	ns.Add( 2 )
	ns.Add( 3 )
	if ns.Known( ) then
		return 1
	endif
	if Sum( ns ) <> 5 or not ns.Known( ) then
		return 2
	endif
	ns.Add( 4 )
	if ns.Known( ) or ns.Total( ) <> 9 then
		return 3
	endif
	' A read-only FOREACH element can call a function that changes only caches
	var shelf as Shelf
	shelf.stored = ns
	foreach n in shelf
		if n.Total( ) <> 9 then
			return 4
		endif
	next
	return 0
endfunction
