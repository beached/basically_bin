' EXPECT: exit 0
' OUTPUT: 3 circle 3 circle!
' OUTPUT: 4 square 4 square!
' OUTPUT: 2 row 2 row!
' OUTPUT: true false
' T.name is a constant of the class that T is
class Circle
	const sides = 3
	const label = "circle"
endclass

class Square
	const sides = 4
	const label = "square"
	private const secret = 1
endclass

class Row( of T )
	const sides = 2
	const label = "row"
	var x as T
endclass

class Shape( of T )
	function sides( ) as Int64
		return T.sides
	endfunction
endclass

function Describe( of T )( _ as T )
	const text = T.label + "!"
	std.io.println( "{} {} {} {}", T.sides, T.label, Shape( of T )( ).sides( ), text )
endfunction

function HasSides( of T )( _ as T ) as Boolean
	return std.refl.valid( T.sides )
endfunction

function Main( ) as Int32
	Describe( Circle( ) )
	Describe( Square( ) )
	Describe( Row( of Int64 )( ) )
	std.io.println( "{} {}", HasSides( Square( ) ), HasSides( "text" ) )
	return 0
endfunction
