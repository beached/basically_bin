' EXPECT: exit 0
' The unit after the last one of a Char8[] is always 0, and is not part of its
' size.  C's strlen looks for the 0, so it agrees with size( )
declare function strlen lib "c" ( units as Char8[] ) as UInt64
declare function TextLength lib "c" alias "strlen" ( text as CString ) as UInt64
declare function memset lib "c" ( units as Char8[] mutable, value as Int32, count as UInt64 )

unsafe function Good( units as Char8[], size as Int64 ) as Boolean
	return units.size( ) = size and strlen( units ) as Int64 = size
endfunction

unsafe function GoodText( text as String, size as Int64 ) as Boolean
	return TextLength( text ) as Int64 = size and Good( text.code_units( ), size )
endfunction

unsafe function Overwrite( units as Char8[] mutable )
	' One too many, over the 0
	memset( units, 120, ( units.size( ) + 1 ) as UInt64 )
endfunction

' Every change, starting from units that are borrowed, or not
function Changes( start as Char8[] ) as Boolean
	var x = 120 as Char8
	var a = start
	var size = start.size( )
	if not Good( a, size ) then
		return false
	endif
	var last = a.pop( )
	if last <> start[size - 1] or not Good( a, size - 1 ) then
		return false
	endif
	a = start
	a.resize( 2 )
	if not Good( a, 2 ) then
		return false
	endif
	a = start
	a.remove( 1, 2 )
	if not Good( a, size - 2 ) then
		return false
	endif
	a.clear( )
	if not Good( a, 0 ) then
		return false
	endif
	' Across several growths of the storage
	for n = 1 to 70
		a.append( x )
		if not Good( a, n ) then
			return false
		endif
	next
	a = start
	a.insert( 1, x )
	a.append_all( a )
	if not Good( a, 2 * size + 2 ) then
		return false
	endif
	a.reserve( 500 )
	if not Good( a, 2 * size + 2 ) or not Good( a.slice( 1, 3 ), 3 ) or not Good( a.slice( 1, 0 ), 0 ) then
		return false
	endif
	a = start
	Overwrite( a )
	return Good( a, size ) and a[0] = x
endfunction

function Main( args as String[] ) as Int32
	var x = 120 as Char8
	var owned = { x, 97 as Char8, 98 as Char8, 99 as Char8 }
	if not Changes( owned ) or not Changes( "abcd".code_units( ) ) then
		return 1
	endif
	var empty as Char8[]
	if not Good( empty, 0 ) or not Good( Char8[5]( x ), 5 ) or not Good( Char8[0], 0 ) then
		return 2
	endif
	' e and a combining accent are one Char and three units
	var s = "abc"
	s[1] = Char( "e\u0301" )
	if not GoodText( s, 5 ) or not GoodText( "", 0 ) or not GoodText( "abc" + "d", 4 ) then
		return 3
	endif
	if not GoodText( Char( "é" ) as String, 2 ) or not GoodText( args[0], args[0].code_units( ).size( ) ) then
		return 4
	endif
	return 0
endfunction
