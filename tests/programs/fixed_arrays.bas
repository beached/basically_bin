' EXPECT: exit 0
' OUTPUT: 5 0 7 4
' OUTPUT: 12 21 14
' OUTPUT: 42 second [] first
' OUTPUT: 6 2 3 2
' OUTPUT: 123456 4
' OUTPUT: x!x!y!
' OUTPUT: 9 3 105 Int64[const 4] 2
' OUTPUT: changedbc abc
' OUTPUT: 103 1
' OUTPUT: hi 2
' OUTPUT: 7 50
' OUTPUT: Board { cells as Int32[const 2, 2] = 9 label as String }
' OUTPUT: 8 Int64[const 3] Int64 2 false true
' OUTPUT: 4 0 2 4
' OUTPUT: [] kept other
' Fixed arrays, Type[const n]: their size is part of their type, and their
' elements are held in place, with no heap storage
const width = 3

class Grid
	var cells as Int32[const 2, width]
	var names as String[const 2]
endclass

function Total( values as Int64[] ) as Int64
	var sum = 0
	foreach v in values
		sum = sum + v
	next
	return sum
endfunction

function Squares( ) as Int64[const 4]
	var result as Int64[const 4]
	for i = 0 to 4
		result[i] = i * i
	next
	return result
endfunction

function Join( parts as String[] ) as String
	var text = ""
	foreach p in parts
		text = text + p
	next
	return text
endfunction

function Keep( parts as String[] ) as String[]
	return parts
endfunction

function Changed( values as Int64[] ) as Int64
	values[0] = 100
	values.append( 1 )
	return values[0] + values.size( )
endfunction

function Word( units as Char8[] ) as Char8[]
	var copy = units
	return copy
endfunction

function Twice( a as Int64[], b as Int64[const 2] mutable ) as Int64
	b[0] = 50
	return a[0]
endfunction

alias refl = std.refl

class Board
	var cells as Int32[const 2, 2]
	var label = "b"
endclass

function Describe( value ) as String
	var text = refl.typename( value ) + " {"
	foreach m in refl.members( refl.typeof( value ) )
		text = text + " " + m.name + " as " + refl.typename( m )
		if refl.typename( m ) = "Int32[const 2, 2]" then
			var copy as refl.typeof( m )
			copy = refl.member( value, m )
			text = text + " = " + copy[1, 1] as String
		endif
	next
	return text + " }"
endfunction

function Largest( values )
	var best = values[0]
	foreach v in values
		if v > best then
			best = v
		endif
	next
	return best
endfunction

function Basics( )
	var a as Int64[const 4]
	a[0] = 5
	a[3] = 7
	std.io.println( "{} {} {} {}", a[0], a[1], a[3], a.size( ) )
	var b = a
	b[1] = 9
	std.io.println( "{} {} {}", Total( a ), Total( b ), Total( Squares( ) ) )
	var g = Grid( )
	g.cells[1, 2] = 42
	g.names[1] = "second"
	var h = g
	h.names[0] = "first"
	std.io.println( "{} {} [{}] {}", g.cells[1, 2], g.names[1], g.names[0], h.names[0] )
	std.io.println( "{} {} {} {}", g.cells.size( ), g.cells.size( 0 ), g.cells.size( 1 ), g.cells.rank( ) )
	var lit = { 1, 2, 3, 4, 5, 6 } as Int32[const 2, 3]
	var text = ""
	foreach v in lit
		text = text + v as String
	next
	std.io.println( "{} {}", text, lit[1, 0] )
	var words as String[const 3]
	words.fill( "x" )
	words[2] = "y"
	foreach w in words
		w = w + "!"
	next
	std.io.println( words[0] + words[1] + words[2] )
	var s = Squares( )
	s.reverse( )
	var part = s.slice( 1, 2 )
	part.append( 100 )
	std.io.println( "{} {} {} {} {}", s[0], part.size( ), Total( part ), std.refl.typename( s ), std.refl.rank( Int32[const 2, 3] ) )
endfunction

function Passing( )
	var parts as String[const 3]
	parts[0] = "a"
	parts[1] = "b"
	parts[2] = "c"
	var kept = Keep( parts )
	parts[0] = "changed"
	std.io.println( "{} {}", Join( parts ), Join( kept ) )
	var n as Int64[const 2]
	n[0] = 1
	std.io.println( "{} {}", Changed( n ), n[0] )
	var units = { 104 as Char8, 105 as Char8 } as Char8[const 2]
	var w = Word( units )
	units[0] = 120 as Char8
	std.io.println( "{} {}", String( w ), w.size( ) )
	var m as Int64[const 2]
	m[0] = 7
	std.io.println( "{} {}", Twice( m, m ), m[0] )
endfunction

function Reflecting( )
	var b = Board( )
	b.cells[1, 1] = 9
	std.io.println( Describe( b ) )
	var f = { 3, 8, 2 } as Int64[const 3]
	alias Element = refl.elementtype( refl.typeof( f ) )
	var e as Element
	std.io.println( "{} {} {} {} {} {}", Largest( f ), refl.typename( f ), refl.typename( e ), refl.rank( refl.typeof( b.cells ) ), refl.valid( f.append( 1 ) ), refl.valid( f.fill( 1 ) ) )
endfunction

function Converting( )
	var a as Int32[const 3]
	a[1] = 2
	var b = a as Int32[]
	b.append( 4 )
	a[0] = 9
	std.io.println( "{} {} {} {}", b.size( ), b[0], b[1], b[3] )
endfunction

function Moving( )
	var names as String[const 2]
	names[0] = "kept"
	var taken = take( names )
	var swapped as String[const 2]
	swapped[1] = "other"
	swap( taken, swapped )
	std.io.println( "[{}] {} {}", names[0], swapped[0], taken[1] )
endfunction

function Main( ) as Int32
	Basics( )
	Passing( )
	Reflecting( )
	Converting( )
	Moving( )
	return 0
endfunction
