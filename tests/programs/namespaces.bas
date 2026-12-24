' EXPECT: exit 0
' OUTPUT: 25.0
' OUTPUT: 100.0
' OUTPUT: 9.0 4
' Namespaces: names in them are always used by their full name, or by an ALIAS
namespace geometry
	class Point
		var x = 0.0
		var y = 0.0

		function Point( )
		endfunction

		function Point( x as Float64, y as Float64 )
			self.x = x
			self.y = y
		endfunction
	endclass

	function Distance( a as geometry.Point, b as geometry.Point ) as Float64
		return ( a.x - b.x ) * ( a.x - b.x ) + ( a.y - b.y ) * ( a.y - b.y )
	endfunction

	namespace shapes
		const Sides = 4
	endnamespace
endnamespace

' A namespace can be opened again
namespace geometry.shapes
	function Square( side as Float64 ) as Float64
		return side * side
	endfunction
endnamespace

alias Point = geometry.Point
alias Distance = geometry.Distance
alias shapes = geometry.shapes

function Main( ) as Int32
	var a as geometry.Point
	var b = geometry.Point( 3.0, 4.0 )
	std.io.println( geometry.Distance( a, b ) as String )
	var c = Point( 6.0, 8.0 )
	std.io.println( Distance( a, c ) as String )
	std.io.println( "{} {}", shapes.Square( 3.0 ), geometry.shapes.Sides )
	return 0
endfunction
