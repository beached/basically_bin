' EXPECT: exit 0
' OUTPUT: 1 2 3 4 (2x2)
' OUTPUT: 76 5 2 4
' OUTPUT: 1 2 0 100 4 0 0 0 0 (3x3)
' OUTPUT: 1 2 3 4 (2x2)
' OUTPUT: 4 3 2 1 (2x2)
' OUTPUT: 2 6 4 8 (2x2)
' OUTPUT: 2 6 0 (1x3)
' OUTPUT: 7 7 7 (1x3)
' OUTPUT: (0x0)
' OUTPUT: (5x0)
' OUTPUT: (0x0)
' OUTPUT: (2x0)
' OUTPUT: true
' OUTPUT: 8.0 0.5 0.0 0.0 5
' OUTPUT: 5 321
' OUTPUT: 6 3 Int32[const 2, 3]
' OUTPUT: 60
' OUTPUT: 1 2 3 4 (2x2)
' OUTPUT: 5
' OUTPUT: 94
' OUTPUT: corner||
' OUTPUT: 5 Int64[,][]
' OUTPUT: 10
' OUTPUT: 1.0
' OUTPUT: 16
' OUTPUT: true
' OUTPUT: 20
' OUTPUT: wrong 0
import std.task

' Multidimensional arrays: literals, copies, resizes, classes and generics
class Item
	var id = -1
	var text = "new"

	function Item( )
	endfunction

	function Item( n as Int64 )
		id = n
		text = n as String
	endfunction
endclass

class Res
	private var h as Handle
	var id = 0

	function Res( )
	endfunction

	unsafe function Res( n as Int64 )
		id = n
	endfunction
endclass

class Board
	var cells as Int32[,]

	function Board( w as Int64, h as Int64 )
		cells = Int32[w, h]( 1 )
	endfunction
endclass

class Matrix( of T )
	private var values as T[,]

	function Matrix( rows as Int64, columns as Int64 )
		values = T[rows, columns]
	endfunction

	operator []( r as Int64, c as Int64 ) as T
		return values[r, c]
	endoperator

	operator []=( r as Int64, c as Int64, value as T )
		values[r, c] = value
	endoperator
endclass

const table = { { 1, 2, 3 }, { 4, 5, 6 } } as Int32[,]

function Sum( m as Int64[,] ) as Int64
	var total = 0
	for i = 0 to m.size( 0 )
		for j = 0 to m.size( 1 )
			total = total + m[i, j] * ( i * 10 + j )
		next
	next
	return total
endfunction

function Trace( of T )( m as T[,] ) as T
	return m[0, 0] + m[1, 1]
endfunction

function Bump( m as Int64[,] mutable )
	m[1, 0] = 100
	m.resize( 3, 3 )
endfunction

function Identity( n as Int64 ) as Float64[,]
	var m = Float64[n, n]
	for i = 0 to n
		m[i, i] = 1.0
	next
	return m
endfunction

function Show( m as Int64[,] )
	foreach v in m
		std.io.print( "{} ", v )
	next
	std.io.println( "({}x{})", m.size( 0 ), m.size( 1 ) )
endfunction

function Random( seed as Int64 mutable, limit as Int64 ) as Int64
	seed = ( seed * 1103515245 + 12345 ) % 2147483648
	return ( seed / 65536 ) % limit
endfunction

function Main( ) as Int32
	var m = { { 1, 2 }, { 3, 4 } } as Int64[,]
	Show( m )
	std.io.println( "{} {} {} {}", Sum( m ), Trace( m ), m.rank( ), m.size( ) )
	var copy = m
	Bump( copy )
	Show( copy )
	Show( m )
	m = { { m[1, 1], m[1, 0] }, { m[0, 1], m[0, 0] } } as Int64[,]
	Show( m )
	m = m
	foreach v in m
		v = v * 2
	next
	swap( m[0, 0], m[1, 1] )
	Show( m )
	m.resize( m.size( 1 ) - 1, m.size( 0 ) + 1 )
	Show( m )
	m.fill( 7 )
	Show( m )
	m.clear( )
	Show( m )
	Show( Int64[5, 0] )
	Show( { } )
	Show( { { }, { } } )
	std.io.println( m.is_empty( ) as String )
	' Three dimensions
	var c = Float64[2, 3, 4]( 0.5 )
	c[1, 2, 3] = 8.0
	c.resize( 3, 3, 5 )
	std.io.println( "{} {} {} {} {}", c[1, 2, 3], c[0, 0, 3], c[0, 0, 4], c[2, 0, 0], c.size( 2 ) )
	var cube = { { { 1 }, { 2 } }, { { 3 }, { 4 } }, { { 5 }, { 6 } } } as Int64[,,]
	std.io.println( "{} {}{}{}", cube[2, 0, 0], cube.size( 0 ), cube.size( 1 ), cube.size( 2 ) )
	' Constants and fixed arrays
	std.io.println( "{} {} {}", table[1, 2], table.size( 1 ), std.refl.typename( std.refl.typeof( table ) ) )
	var wide = table as Int32[,]
	wide.resize( 2, 4 )
	std.io.println( "{}{}", wide[1, 2], wide[1, 3] )
	var fixed = { 1, 2, 3, 4 } as Int64[const 2, 2]
	Show( fixed )
	std.io.println( Trace( fixed ) as String )
	' In classes, arrays and generics
	var b = Board( 3, 2 )
	b.cells[2, 1] = 9
	var other = b
	other.cells[2, 1] = 4
	std.io.println( "{}{}", b.cells[2, 1], other.cells[2, 1] )
	var x = Matrix( of String )( 2, 2 )
	x[1, 1] = "corner"
	std.io.println( "{}|{}|", x[1, 1], x[0, 1] )
	var list as Int64[,][]
	list.append( Int64[1, 2] )
	list.append( Int64[3, 4] )
	list[1][2, 3] = 5
	std.io.println( "{} {}", list[1][2, 3], std.refl.typename( std.refl.typeof( list ) ) )
	var rows = Int64[][2, 2]
	rows[1, 0].append( 3 )
	std.io.println( "{}{}", rows[1, 0].size( ), rows[0, 1].size( ) )
	std.io.println( Identity( 3 )[2, 2] as String )
	var work = std.task.run( function( ) Identity( 4 ) )
	std.io.println( std.task.wait( work ).size( ) as String )
	var letters = { { 97 as Char8, 98 as Char8 } } as Char8[,]
	letters.resize( 2, 2 )
	std.io.println( ( letters[0, 1] = ( 98 as Char8 ) ) as String )
	' What can only be moved
	var r1 = Res( 1 )
	var r2 = Res( 2 )
	var res = { { r1, r2 } } as Res[,]
	res.resize( 2, 3 )
	var moved = res
	std.io.println( "{}{}", moved[0, 1].id, moved[1, 1].id )
	' Random sizes, against what each element should be
	var seed = 42
	var wrong = 0
	for round = 0 to 400
		var o0 = Random( seed, 5 )
		var o1 = Random( seed, 5 )
		var o2 = Random( seed, 5 )
		var n0 = Random( seed, 6 )
		var n1 = Random( seed, 6 )
		var n2 = Random( seed, 6 )
		var a = Item[o0, o1, o2]
		for i = 0 to o0
			for j = 0 to o1
				for k = 0 to o2
					a[i, j, k] = Item( i * 100 + j * 10 + k )
				next
			next
		next
		a.resize( n0, n1, n2 )
		if a.size( ) <> n0 * n1 * n2 then
			wrong = wrong + 1
		endif
		for i = 0 to n0
			for j = 0 to n1
				for k = 0 to n2
					var id = -1
					var text = "new"
					if i < o0 and j < o1 and k < o2 then
						id = i * 100 + j * 10 + k
						text = id as String
					endif
					if a[i, j, k].id <> id or a[i, j, k].text <> text then
						wrong = wrong + 1
					endif
				next
			next
		next
	next
	std.io.println( "wrong {}", wrong )
	return 0
endfunction
