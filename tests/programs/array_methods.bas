' EXPECT: exit 0
' The methods that change an array's size and order
function Same( a as Int64[], b as Int64[] ) as Boolean
	if a.size( ) <> b.size( ) then
		return false
	endif
	for i = 0 to a.size( )
		if a[i] <> b[i] then
			return false
		endif
	next
	return true
endfunction

function Main( ) as Int32
	var a = {1, 2, 3}
	a.append( 4 )
	if not Same( a, {1, 2, 3, 4} ) then
		return 1
	endif
	' Appending an element of the array itself, while it grows
	for i = 0 to 100
		a.append( a[0] )
	next
	if a.size( ) <> 104 or a[103] <> 1 then
		return 2
	endif
	a.resize( 2 )
	a.append_all( a )
	if not Same( a, {1, 2, 1, 2} ) then
		return 3
	endif
	a.insert( 0, 9 )
	a.insert( 5, 8 )
	a.insert( 2, 7 )
	if not Same( a, {9, 1, 7, 2, 1, 2, 8} ) then
		return 4
	endif
	a.remove( 0 )
	a.remove( 2, 3 )
	if not Same( a, {1, 7, 8} ) then
		return 5
	endif
	if a.pop( ) <> 8 or a.size( ) <> 2 then
		return 6
	endif
	a.resize( 4 )
	if not Same( a, {1, 7, 0, 0} ) then
		return 7
	endif
	a.reverse( )
	if not Same( a, {0, 0, 7, 1} ) then
		return 8
	endif
	var s = a.slice( 1, 2 )
	if not Same( s, {0, 7} ) then
		return 9
	endif
	a.fill( 5 )
	if not Same( a, {5, 5, 5, 5} ) then
		return 10
	endif
	a.reserve( 1000 )
	a.clear( )
	if not a.is_empty( ) then
		return 11
	endif
	a.append( 3 )
	if not Same( a, {3} ) or not Same( a.slice( 1, 0 ), Int64[0] ) then
		return 12
	endif
	return 0
endfunction
