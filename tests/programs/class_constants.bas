' EXPECT: exit 0
' OUTPUT: origin origin! 2
' OUTPUT: origin hidden 2
' OUTPUT: 4 4
' OUTPUT: folded
' OUTPUT: origin!?
' CONSTs in classes: Class.name outside, the bare name in the class's
' functions, CONSTs and member variables, PRIVATE ones, and a class in a
' namespace
namespace geo
	class Point
		const origin_name = "origin"
		const scale = 2
		private const secret = "hidden"
		const title = origin_name + "!"
		var x = 1 * scale
		var label = origin_name

		function Describe( ) as String
			return label + " " + secret + " " + x as String
		endfunction
	endclass
endnamespace

class Grid
	const width = 4
	var cells = Int64[width]
endclass

function Main( ) as Int32
	var p as geo.Point
	std.io.println( "{} {} {}", geo.Point.origin_name, geo.Point.title, geo.Point.scale )
	std.io.println( p.Describe( ) )
	var g as Grid
	std.io.println( "{} {}", g.cells.size( ), Grid.width )
	if geo.Point.origin_name = "origin" then
		std.io.println( "folded" )
	endif
	const local = geo.Point.title + "?"
	std.io.println( local )
	return 0
endfunction
