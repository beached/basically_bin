' EXPECT: exit 0
' OUTPUT: [1 2 ][][3 ] [7 5 8 ][6 ][3 ][9 ]
' OUTPUT: [1 2 ][][3 ]Int32[][]Int32[][]
' OUTPUT: [1 2 ][4 ][3 ][1 2 3 ][][4 ][é b ][c ]
' OUTPUT: 2204
' OUTPUT: [][][1 ][0 6 ][5 6 ]
' OUTPUT: 42
' OUTPUT: [10 11 ][3 ][2 ][1 ][10 11 ][10 11 ][3 ][2 ][1 ][10 11 ][][][3 ][2 ]
' OUTPUT: [0 ][0 ]1
' OUTPUT: x1
' OUTPUT: [1 ]
' OUTPUT: 37123
' OUTPUT: popped 3 ~2 ~1 cleared
' OUTPUT: ~3 
' OUTPUT: [0 é ][1 é ][2 é ]
import std.task

' Arrays whose elements are arrays
const table = { { 1, 2, 3 }, { }, { 4 } }
const names = { { "é", "b" }, { "c" } }
alias Row = Int32[]
class Res
	private var h as Handle
	var id = 0

	unsafe function Res( n as Int64 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.print( "~{} ", id )
		endif
	endfunction
endclass

class Grid
	var rows as Int64[][]

	function Grid( w as Int64, h as Int64 )
		rows = Int64[][h]( Int64[w] )
	endfunction

	function sum( ) as Int64
		var total = 0
		foreach row in rows
			foreach cell in row
				total = total + cell
			next
		next
		return total
	endfunction
endclass

class Stack( of T )
	private var items as T[]

	function Push( value as T )
		items.append( value )
	endfunction

	function pop( ) as T
		return items.pop( )
	endfunction
endclass

function Show( of T )( rows as T[][] ) as String
	var result = ""
	foreach row in rows
		result = result + "["
		foreach x in row
			result = result + x as String + " "
		next
		result = result + "]"
	next
	return result
endfunction

function Grow( rows as Int32[][] mutable )
	rows.append( { 9 } )
	rows[0].append( 8 )
	rows[0][0] = 7
endfunction

function First( of T )( xs as T[] ) as T
	return xs[0]
endfunction

function Main( ) as Int32
	var a as Int32[][]
	a.append( { 1, 2 } )
	a.append( { } )
	a.append( { 3 } )
	var b = a
	b[0][1] = 5
	b[1].append( 6 )
	Grow( b )
	std.io.println( "{} {}", Show( a ), Show( b ) )
	var row = a as Row[]
	std.io.println( Show( row ) + std.refl.typename( std.refl.typeof( row ) ) + std.refl.typename( std.refl.elementtype( Int32[][][] ) ) )
	' Literals, constants and creation
	var l = { { 1, 2 }, { }, { 3 } }
	l[1].append( 4 )
	std.io.println( Show( l ) + Show( table ) + Show( names ) )
	var deep = { { { 1 }, { 2, 3 } }, { } } as Int32[][][]
	deep[1].append( { 4 } )
	deep[0][1][0] = 20
	std.io.println( "{}{}{}", deep.size( ), deep[0][1][0], deep[1][0][0] )
	var made = Int32[][3]
	made[2].append( 1 )
	var filled = Int32[][2]( { 5, 6 } )
	filled[0][0] = 0
	std.io.println( Show( made ) + Show( filled ) )
	var g = Grid( 3, 2 )
	g.rows[1][2] = 40
	g.rows[0][0] = 2
	std.io.println( g.sum( ) as String )
	' Methods
	var m = { { 1 }, { 2 }, { 3 }, { 4 } }
	m.reverse( )
	m.insert( 1, { 10, 11 } )
	m.remove( 0 )
	m.append( m[0] )
	m.append_all( m )
	m.resize( 12 )
	std.io.println( Show( m ) + Show( m.slice( 1, 2 ) ) )
	m.fill( { 0 } )
	m.resize( 2 )
	swap( m[0], m[1] )
	std.io.println( "{}{}", Show( m ), m.pop( ).size( ) )
	' Generic classes and functions
	var s as Stack( of String[] )
	s.Push( { "x", "é" } )
	s.Push( { "z" } )
	_ = s.pop( )
	std.io.println( "{}{}", First( s.pop( ) ), First( First( a ) ) )
	var o = std.some( { { 1 } } )
	std.io.println( Show( o.value( ) ) )
	' Fixed arrays inside, and of arrays
	var points as Int32[const 2][]
	points.append( { 1, 2 } )
	points.append( { 3, 4 } )
	points[1][0] = 30
	var total = 0
	foreach p in points
		total = total + p[0] + p[1]
	next
	var buckets as String[][const 3]
	buckets[1].append( "one" )
	var copy = buckets
	copy[1].append( "two" )
	std.io.println( "{}{}{}{}", total, buckets[1].size( ), copy[1].size( ), copy.size( ) )
	' What can only be moved
	if true then
		var rs as Res[][]
		var r1 as Res[]
		r1.append( Res( 1 ) )
		r1.append( Res( 2 ) )
		rs.append( r1 )
		rs.append( { Res( 3 ) } )
		var out = rs.pop( )
		std.io.print( "popped {} ", out[0].id )
		_ = rs[0].pop( )
		rs.clear( )
		std.io.println( "cleared" )
	endif
	std.io.println( "" )
	' All of tasks that give arrays
	var tasks as Task( of String[] )[]
	for i = 0 to 3
		tasks.append( std.task.run( function( ) { i as String, "é" } ) )
	next
	std.io.println( Show( std.task.wait( std.task.all( tasks ) ) ) )
	return 0
endfunction
