' EXPECT: exit 0
' OUTPUT: 832040 ababab! true 110
' OUTPUT: decided
' OUTPUT: {0, 1, 4, 9} 4 Int64[const 4]
' OUTPUT: Point { x = 3, y = 1.5, name = three, tags = {three!} }
' OUTPUT: 3 o 7
' OUTPUT: changed c0
' OUTPUT: 5 5
' OUTPUT: -7 200 65 104 2.5 -0.5
' OUTPUT: 20 12
' OUTPUT: lit (known when compiling)
' OUTPUT: var (worked out when running)
' OUTPUT: n is 4 (known when compiling)
' OUTPUT: 144 true false false
' OUTPUT: 7 true
' A CONST whose value is not a literal is worked out while compiling, by
' running the functions it calls
function Fib( n as Int64 ) as Int64
	if n < 2 then
		return n
	endif
	return Fib( n - 1 ) + Fib( n - 2 )
endfunction

function Twice( text as String, count as Int64 ) as String
	var result = ""
	for i = 0 to count
		result.append( text )
	next
	return result
endfunction

function Squares( ) as Int64[]
	var r as Int64[]
	for i = 0 to 4
		r.append( i * i )
	next
	return r
endfunction

const fib = Fib( 30 )
const line = Twice( "ab", 3 ) + "!"
const big = fib > 800000
' An array becomes a fixed array, as array CONSTs are
const squares = Squares( )

' Objects, with private members, nested objects and arrays of them
class Point
	var x = 0
	var y = 0.0
	var name = ""
	var tags as String[]
endclass

class Shape
	var corners as Point[]
	var origin as Point
	private var secret = 7

	function Secret( ) as Int64
		return secret
	endfunction
endclass

function MakePoint( x as Int64, name as String ) as Point
	var p as Point
	p.x = x
	p.y = x as Float64 / 2.0
	p.name = name
	p.tags.append( name + "!" )
	return p
endfunction

function MakeShape( ) as Shape
	var s as Shape
	for i = 0 to 3
		s.corners.append( MakePoint( i, "c" + i as String ) )
	next
	s.origin = MakePoint( 9, "o" )
	return s
endfunction

const p = MakePoint( 3, "three" )
const shape = MakeShape( )

' A CONST worked out while compiling can be a fixed array's size
function Five( ) as Int64
	return Fib( 5 )
endfunction

const five = Five( )

class Grid
	var cells as Int64[const five]
endclass

' Each kind of number
function Negative( ) as Int32
	return -7
endfunction

function Small( ) as UInt8
	return 200
endfunction

function Letter( ) as Char8
	return 104 as Char8
endfunction

function Half( ) as Float32
	return 2.5 as Float32
endfunction

' An error caught inside is fine
function Caught( ) as Int64
	try
		throw 5
	catch( _ )
	endtry
	return 7
endfunction

' CONST parameters: a constant when the caller has one
function Scale( factor as Int64 const, value as Int64 ) as Int64
	if std.refl.can_evaluate( factor ) then
		const doubled = factor * 2
		return value * doubled
	endif
	return value * factor * 2
endfunction

function Describe( name as String const ) as String
	if std.refl.can_evaluate( name ) then
		const known = name + " (known when compiling)"
		return known
	endif
	return name + " (worked out when running)"
endfunction

function Square( n as Int64 ) as Int64
	return n * n
endfunction

function Noisy( ) as Int64
	std.io.print( "x" )
	return 1
endfunction

function Main( ) as Int32
	const local = Fib( 10 ) * 2
	std.io.println( "{} {} {} {}", fib, line, big, local )
	if big then
		std.io.println( "decided" )
	endif
	std.io.println( "{} {} {}", squares, squares.size( ), std.refl.typename( squares ) )
	std.io.println( p )
	std.io.println( "{} {} {}", shape.corners.size( ), shape.origin.name, shape.Secret( ) )
	var copy = shape
	copy.corners[0].name = "changed"
	std.io.println( "{} {}", copy.corners[0].name, shape.corners[0].name )
	var g as Grid
	var local_cells as Int64[const five]
	std.io.println( "{} {}", g.cells.size( ), local_cells.size( ) )
	const negative = Negative( )
	const small = Small( )
	const letter = Letter( )
	const half = Half( )
	const code = 65 + 0 * negative
	std.io.println( "{} {} {} {} {} {}", negative, small, code, letter as UInt8, half, half - 3.0 as Float32 )
	var three = 3
	std.io.println( "{} {}", Scale( 5, 2 ), Scale( three, 2 ) )
	std.io.println( Describe( "lit" ) )
	var s = "var"
	std.io.println( Describe( s ) )
	const n = 4
	std.io.println( Describe( "n is " + n as String ) )
	std.io.println( "{} {} {} {}", std.refl.evaluate( Square( 12 ) ), std.refl.can_evaluate( Square( 2 ) ), std.refl.can_evaluate( Square( three ) ), std.refl.can_evaluate( Noisy( ) ) )
	const caught = Caught( )
	std.io.println( "{} {}", caught, std.refl.can_evaluate( caught ) )
	return 0
endfunction
