' EXPECT: exit 0
' OUTPUT: 2 nothing nothing true
' OUTPUT: 1 false
' OUTPUT:  Al Bob Zoë ann
' OUTPUT:  Al Bob Zoë ann
' OUTPUT:  Al Bob Zoë ann
' OUTPUT: 2false
' OUTPUT:  1 2 3
' OUTPUT: true2
' OUTPUT:  -1.0 2.0 3.0 nan nan
' OUTPUT: 2
' OUTPUT:  3 4 5
' OUTPUT: truefalse
' OUTPUT: 9
' OUTPUT:  1 9 3
' OUTPUT:  1 3
' OUTPUT: 1
' OUTPUT:  c b a
' OUTPUT: wrong 0
' find, contains, sort and unstable_sort
class Point
	var x = 0
	var y = 0

	function Point( a as Int64, b as Int64 )
		x = a
		y = b
	endfunction
endclass

class Res
	private var h as Handle
	var id = 0

	unsafe function Res( n as Int64 )
		id = n
	endfunction
endclass

class Oops
endclass

operator =( a as Point, b as Point ) as Boolean
	return a.x = b.x and a.y = b.y
endoperator

function Random( seed as Int64 mutable, limit as Int64 ) as Int64
	seed = ( seed * 1103515245 + 12345 ) % 2147483648
	return ( seed / 65536 ) % limit
endfunction

function Largest( values as Int64[] ) as Int64
	values.sort( )
	return values[values.size( ) - 1]
endfunction

function Show( values )
	foreach v in values
		std.io.print( " {}", v )
	next
	std.io.println( )
endfunction

function Main( ) as Int32
	var names = { "Zoë", "ann", "Bob", "Al" }
	std.io.println( "{} {} {} {}", names.find( "Bob" ).value( ), names.find( "x" ), names.find( "Zoë", 1 ), names.contains( "ann" ) )
	std.io.println( "{} {}", names.find( function( n ) n.size( ) = 3, 1 ), names.contains( function( n ) n.size( ) > 3 ) )
	names.sort( )
	Show( names )
	names.sort( function( a, b ) a.size( ) < b.size( ) )
	Show( names )
	names.unstable_sort( )
	Show( names )
	var small = { 3, 1, 2 } as Int8[]
	std.io.println( "{}{}", small.find( 2 ), small.contains( 9 ) )
	small.sort( )
	Show( small )
	var f = { 0.1, 2.5, -1.0 } as Float32[]
	std.io.println( "{}{}", f.contains( 0.1 ), f.find( -1.0 ) )
	var zero = 0.0
	var floats = { zero / zero, 3.0, zero / zero, -1.0, 2.0 }
	floats.sort( )
	Show( floats )
	var fixed = { 5, 4, 3 } as Int64[const 3]
	std.io.println( fixed.find( 3 ) as String )
	fixed.sort( )
	Show( fixed )
	var grid = { { 1, 2 }, { 3, 4 } } as Int64[,]
	std.io.println( "{}{}", grid.contains( 4 ), grid.contains( 5 ) )
	var kept = { 1, 9, 3 }
	std.io.println( Largest( kept ) as String )
	Show( kept )
	var rows = { { 3, 1 }, { 2 }, { } }
	rows.sort( function( a, b ) a.size( ) < b.size( ) )
	rows[2].sort( )
	Show( rows[2] )
	var points = { Point( 1, 2 ), Point( 0, 5 ) }
	std.io.println( points.find( Point( 0, 5 ) ) as String )
	var empty as String[]
	empty.sort( )
	empty.unstable_sort( )
	' An error leaves the array as it was
	var thrown = { "c", "b", "a" }
	try
		thrown.sort( function( a, b )
			if a = "a" then
				throw Oops( )
			endif
			return a < b
		endfunction )
	catch( _ as Oops )
		Show( thrown )
	endtry
	' Random arrays: in order, stable, nothing lost, whatever the function
	var seed = 7
	var wrong = 0
	for round = 0 to 300
		var size = Random( seed, 200 )
		if round = 0 then
			size = 20000
		endif
		var limit = 1 + Random( seed, 300 )
		var ps as Point[]
		var ns as Int64[]
		var rs as Res[]
		var ws as String[]
		var sum = 0
		for i = 0 to size
			var n = Random( seed, limit )
			if round % 4 = 1 then
				n = i
			elseif round % 4 = 2 then
				n = size - i
			endif
			ps.append( Point( n, i ) )
			ns.append( n )
			rs.append( Res( n ) )
			ws.append( n as String )
			sum = sum + n
		next
		var us = ns
		var ds = ns
		var fs = Float64[size]
		for i = 0 to size
			fs[i] = ns[i] as Float64
		next
		ps.sort( function( a, b ) a.x < b.x )
		ns.sort( )
		us.unstable_sort( function( a, b ) a > b )
		ds.sort( function( a, b ) a / 10 < b / 10 )
		fs.sort( )
		rs.sort( function( a, b ) a.id < b.id )
		ws.unstable_sort( )
		for i = 1 to size
			if ps[i].x < ps[i - 1].x or ( ps[i].x = ps[i - 1].x and ps[i].y < ps[i - 1].y ) or ns[i] < ns[i - 1] or us[i] > us[i - 1] or ds[i] / 10 < ds[i - 1] / 10 or fs[i] < fs[i - 1] or rs[i].id < rs[i - 1].id or ws[i] < ws[i - 1] then
				wrong = wrong + 1
			endif
		next
		for i = 0 to size
			if ns[i] <> ps[i].x or us[size - 1 - i] <> ns[i] or rs[i].id <> ns[i] or fs[i] <> ns[i] as Float64 then
				wrong = wrong + 1
			endif
		next
		' Not an order at all
		var noise = round
		_ = noise
		if size < 1000 then
			ps.sort( function( a, b ) ( a.x * 7 + b.y ) % 3 <> 1 )
			rs.unstable_sort( function( _, _ ) true )
			us.unstable_sort( function( a, b ) ( a * 5 + b ) % 2 = 0 )
			for i = 0 to size
				sum = sum * 1 - rs[i].id
			next
			if sum <> 0 then
				wrong = wrong + 1
			endif
			us.sort( )
			for i = 0 to size
				if us[i] <> ns[i] then
					wrong = wrong + 1
				endif
			next
		endif
	next
	std.io.println( "wrong {}", wrong )
	return 0
endfunction
