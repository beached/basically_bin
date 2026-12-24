' EXPECT: exit 0
' FLAGS: -fno-inline
class BoundedList
	private var items as Int32[]
	private var count = 0
	Invariant( count >= 0 and count <= items.size( ), "count {} exceeds {}", count, items.size( ) )

	function BoundedList( capacity as Int64 )
		Pre( capacity >= 0 )
		items = Int32[capacity]
		count = 0
	endfunction

	private function bump_raw( )
		count = count + 1
	endfunction

	private function clamp_raw( )
		if count > items.size( ) then
			count = items.size( )
		endif
	endfunction

	function push_or_clamp( v as Int32 )
		if count < items.size( ) then
			items[count] = v
		endif
		' Temporarily breaks invariant if full, then private helper restores it.
		bump_raw( )
		clamp_raw( )
	endfunction

	function size( ) as Int64
		return count
	endfunction

	function last( ) as Int32
		Pre( count > 0, "empty list" )
		return items[count - 1]
	endfunction
endclass

class Pair( of T )
	private var a as T
	private var b as T
	Invariant( a <= b )

	function Pair( x as T, y as T )
		if x <= y then
			a = x
			b = y
		else
			a = y
			b = x
		endif
	endfunction

	function lo( ) as T
		return a
	endfunction

	function hi( ) as T
		return b
	endfunction
endclass

class DefaultValid
	private var n = 1
	Invariant( n > 0 )

	function get( ) as Int64
		return n
	endfunction
endclass

function Main( ) as Int32
	var list = BoundedList( 2 )
	list.push_or_clamp( 10 )
	list.push_or_clamp( 20 )
	list.push_or_clamp( 30 )
	if list.size( ) <> 2 or list.last( ) <> 20 then
		return 1
	endif
	var p = Pair( of Int64 )( 9, 3 )
	if p.lo( ) <> 3 or p.hi( ) <> 9 then
		return 2
	endif
	var d = DefaultValid( )
	if d.get( ) <> 1 then
		return 3
	endif
	return 0
endfunction
