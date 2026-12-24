' EXPECT: exit 0
' OUTPUT: -9223372036854775808 9223372036854775807 18446744073709551615
' OUTPUT: 0 1 22 23
' OUTPUT: abcdefghijklmnopqrstuv!
' OUTPUT: ab|ab!|abc
' Short text: the longest numbers, a Char8[] growing past 22 units, copies, a
' move and changes in place, checked by C's strlen as well as size( )
declare function strlen lib "c" ( units as Char8[] ) as UInt64

unsafe function Agrees( units as Char8[] ) as Boolean
	return strlen( units ) as Int64 = units.size( )
endfunction

unsafe function Main( ) as Int32
	' The longest numbers
	var low = -9223372036854775807 - 1
	var high = 9223372036854775807
	var top = UInt64( 18446744073709551615 )
	std.io.println( "{} {} {}", low, high, top )
	var a as Char8[]
	var sizes = ""
	for n = 0 to 24
		if not Agrees( a ) or a.size( ) <> n then
			return 1
		endif
		if n = 0 or n = 1 or n = 22 or n = 23 then
			sizes = sizes + n as String + " "
		endif
		a.append( ( 97 + n ) as Char8 )
	next
	std.io.println( sizes.code_units( ).slice( 0, sizes.size( ) - 1 ) as String )
	' Back down to 22, and every unit survives
	a.resize( 22 )
	a.append( 33 as Char8 )
	if not Agrees( a ) then
		return 2
	endif
	std.io.println( String( a ) )
	' Copies are independent of it
	var b as Char8[]
	b.append( 97 as Char8 )
	b.append( 98 as Char8 )
	var c = b
	c.append( 33 as Char8 )
	var d = b
	d.insert( 2, 99 as Char8 )
	' A move takes the units with it
	var e = take( d )
	if not Agrees( b ) or not Agrees( c ) or not Agrees( e ) or d.size( ) <> 0 then
		return 3
	endif
	std.io.println( "{}|{}|{}", String( b ), String( c ), String( e ) )
	' Removing and reversing in place
	e.remove( 0 )
	e.reverse( )
	if String( e ) <> "cb" or not Agrees( e ) then
		return 4
	endif
	return 0
endfunction
