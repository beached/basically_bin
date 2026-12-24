' EXPECT: exit 0
' OUTPUT: 5 9 14
' OUTPUT: 4 5 3 true
' OUTPUT: 4 [3 4 5 ]
' OUTPUT: [2 3 ][1 2 9 ]
' OUTPUT: [1 2 ] 49
' OUTPUT: [1 2 ] 40
' OUTPUT: [2 3 ] 99
' OUTPUT: [1 2 ] 33 33
' OUTPUT: 1 2 3 1 2 [7 7 7 ]
' OUTPUT: 7 [7 7 7 7 ]
' OUTPUT: 1 2 held 82
' OUTPUT: 10 20 [1 2 3 ]
' OUTPUT: [1 2 3 1 2 ]
' OUTPUT: 3 [1 2 3 1 2 ]
' OUTPUT: [a text that is long enough to be on the heap c ] c
' OUTPUT: [a a text that is long enough to be on the heap c ]
' OUTPUT: [3 ] [5 ] 2
' OUTPUT: hello 3 12
' OUTPUT: [] true
' OUTPUT: 1 2 2
' slice( ) refers to the array's elements where nobody can tell, and is a copy
' everywhere else

declare function strlen lib "c" ( units as Char8[] ) as UInt64

function Show( of T )( values as T[] ) as String
	var text = "["
	foreach v in values
		text = text + std.format( "{} ", v )
	next
	return text + "]"
endfunction

function Total( values as Int64[] ) as Int64
	var total = 0
	foreach v in values
		total = total + v
	next
	return total
endfunction

' Grows more, which moves its elements, while values is used
function Grow( values as Int64[], more as Int64[] mutable ) as String
	for i = 1 to 48
		more.append( i )
	next
	return Show( values )
endfunction

function Replace( values as Int64[] mutable ) as Int64
	values = Int64[40]( 5 )
	return values.size( )
endfunction

function Pair( values as Int64[], count as Int64 ) as String
	return std.format( "{} {}", Show( values ), count )
endfunction

function Run( of F )( values as Int64[], work as F ) as String
	work( )
	return std.format( "{} ", Show( values ) )
endfunction

function Keep( values as Int64[] ) as Int64[]
	return values
endfunction

function Take( values as Int64[] ) as Int64
	values.append( 1 )
	return values.size( )
endfunction

class Items
	var values as Int64[]

	function Items( )
		values = { 1, 2, 3 }
	endfunction

	function add( more as Int64[] )
		for i = 0 to 30
			values.append_all( more )
		next
	endfunction

	function grow( ) as Int64
		values.reserve( 1000 )
		values[0] = 100
		return values.size( )
	endfunction

	' Both change self while the slice is used
	function test( ) as String
		add( values.slice( 0, 1 ) )
		return Pair( values.slice( 0, 2 ), grow( ) )
	endfunction

	function each( )
		foreach v in values.slice( 0, 3 )
			std.io.print( "{} ", v )
			if v = 2 then
				values.clear( )
				values.append( 100 )
			endif
		next
	endfunction
endclass

unsafe function Length( units as Char8[] ) as UInt64
	return strlen( units )
endfunction

function Main( ) as Int32
	var a = { 1, 2, 3, 4, 5 } as Int64[]
	var fixed as Int64[const 3]
	fixed[0] = 2
	fixed[2] = 3
	std.io.println( "{} {} {}", Total( a.slice( 1, 2 ) ), Total( a.slice( 3 ) ), Total( a.slice( 1 ) ) )
	std.io.println( "{} {} {} {}", a.slice( 1, 3 )[2], Total( fixed.slice( 0 ) ), a.slice( 2 ).size( ), a.slice( 1 ).contains( 5 ) )
	' A slice of a slice
	std.io.println( "{} {}", a.slice( 1 ).slice( 1, 3 )[1], Show( a.slice( 1 ).slice( 1 ) ) )
	' What is kept is a copy
	var kept = a.slice( 1, 2 )
	var same = Keep( a.slice( 0, 2 ) )
	a[1] = 7
	same.append( 9 )
	std.io.println( "{}{}", Show( kept ), Show( same ) )
	' Changed by the function, through another argument
	var b = { 1, 2 } as Int64[]
	std.io.println( "{} {}", Grow( b.slice( 0 ), b ), b.size( ) )
	' Changed while a later argument is worked out
	var c = { 1, 2, 3 } as Int64[]
	std.io.println( Pair( c.slice( 0, 2 ), Replace( c ) ) )
	' Changed by a lambda the function is given
	var d = { 2, 3 } as Int64[]
	std.io.println( "{}{}", Run( d.slice( 0 ), function( ) d = Int64[99] ), d.size( ) )
	' Changed by a member function, on self
	var items = Items( )
	std.io.println( "{} {}", items.test( ), items.values.size( ) )
	items = Items( )
	items.each( )
	' Changed or moved by the loop over it
	var e = { 1, 2, 3 } as Int64[]
	foreach v in e.slice( 0, 2 )
		std.io.print( "{} ", v )
		e = Int64[3]( 7 )
	next
	std.io.println( Show( e ) )
	foreach v in e.slice( 1, 2 )
		var taken = e
		taken.append( v )
		std.io.println( "{} {}", v, Show( taken ) )
		break
	next
	' Changed by a lambda inside an array the loop uses
	var f = { 1, 2 } as Int64[]
	var held = { function( ) f.append_all( Int64[40]( 8 ) ) }
	foreach v in f.slice( 0, 2 )
		std.io.print( "{} ", v )
		held[0]( )
	next
	std.io.println( "held {}", f.size( ) )
	' The loop changes the elements of its own copy
	var g = { 1, 2, 3 } as Int64[]
	foreach v in g.slice( 0, 2 )
		v = v * 10
		std.io.print( "{} ", v )
	next
	std.io.println( Show( g ) )
	' Added to itself
	g.append_all( g.slice( 0, 2 ) )
	std.io.println( Show( g ) )
	' A parameter the function owns
	std.io.println( "{} {}", Take( g.slice( 1, 2 ) ), Show( g ) )
	' Elements that own memory
	var texts = { "a", "a text that is long enough to be on the heap", "c" } as String[]
	std.io.println( "{} {}", Show( texts.slice( 1, 2 ) ), texts.slice( 1, 2 )[1] )
	foreach text in texts.slice( 0, 2 )
		text = text + "!"
	next
	std.io.println( Show( texts ) )
	' Rows of an array of arrays
	var rows = { { 1, 2 }, { 3, 4 }, { 5 } } as Int64[][]
	foreach row in rows.slice( 1, 2 )
		std.io.print( "{} ", Show( row.slice( 0, 1 ) ) )
		row.append( 1 )
	next
	std.io.println( "{}", rows[1].size( ) )
	' C is given text that ends in a 0
	var units = "hello, world".code_units( )
	std.io.println( "{} {} {}", String( units.slice( 0, 5 ) ), Length( units.slice( 7, 3 ) ), Length( units ) )
	std.io.println( "{} {}", Show( a.slice( 5, 0 ) ), a.slice( 5, 0 ).is_empty( ) )
	' Changed by another lambda, which a lambda using the slice calls
	var h = { 1, 2 } as Int64[]
	var change = function( )
		h = Int64[50]( 6 )
	endfunction
	var both = function( )
		foreach v in h.slice( 0, 2 )
			std.io.print( "{} ", v )
			change( )
		next
	endfunction
	both( )
	std.io.println( "{}", h.size( ) )
	return 0
endfunction
