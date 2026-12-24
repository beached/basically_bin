' EXPECT: exit 0
' OUTPUT: green 200 true
' OUTPUT: {blue, red}
' OUTPUT: blue blue
' OUTPUT: {red, red, red}
' OUTPUT: {red, red}
' OUTPUT: {red, blue, blue}
' OUTPUT: 18446744073709551615 top
' OUTPUT: -128 low
' OUTPUT: caught green
' OUTPUT: Color.red red
' OUTPUT: 7

namespace shapes
	' None of its values is 0, and it is held unsigned
	enum Color as UInt8
		red = 100
		green = 200
		blue = 250
	endenum

	' In its own namespace, a name needs no prefix
	function Pick( n as Int32 ) as Color
		if n = 0 then
			return Color.red
		endif
		return Color.blue
	endfunction
endnamespace

enum Wide as UInt64
	bottom
	top = 18446744073709551615
endenum

enum Tiny as Int8
	low = -128
	high = 127
endenum

alias Color = shapes.Color

const chosen = shapes.Color.green
const both = { shapes.Color.blue, shapes.Color.red }
const worked_out = shapes.Pick( 1 )
const converted = 250 as Color
const sizes = { 7, 8 }

class Cell
	public var color as Color
endclass

function Paint( ) as Int32
	throw shapes.Color.green
endfunction

function Main( ) as Int32
	std.io.println( "{} {} {}", chosen, chosen as Int32, chosen < shapes.Color.blue )
	std.io.println( "{}", both )
	std.io.println( "{} {}", worked_out, converted )
	' Every place a default is made has the first value listed, not 0
	var fixed as Color[const 3]
	std.io.println( "{}", fixed )
	var some = Color[2]
	std.io.println( "{}", some )
	var grown = { shapes.Color.red }
	grown.resize( 1 )
	grown.append( shapes.Pick( 5 ) )
	grown.append( shapes.Color.blue )
	std.io.println( "{}", grown )
	std.io.println( "{} {}", Wide.top as UInt64, UInt64( 18446744073709551615 ) as Wide )
	std.io.println( "{} {}", Tiny.low as Int32, -128 as Tiny )
	try
		std.io.println( "{}", Paint( ) )
	catch( thrown as Color )
		std.io.println( "caught {}", thrown )
	endtry
	var cell = Cell( )
	var grid = Color[1]
	grid.resize( 2 )
	std.io.println( "Color.{} {}", cell.color, grid[1] )
	std.io.println( "{}", sizes[( shapes.Color.red as Int32 ) - 100] )
	return 0
endfunction
