' EXPECT: exit 0
' OUTPUT: 3.0 12.0 48.0
' OUTPUT: 42 187 42
' OUTPUT: x 1000
' OUTPUT: 75.0
' OUTPUT: shapes.Box( of shapes.Circle )
' OUTPUT: 3
' OUTPUT: 1 UInt8
' OUTPUT: Int32 Int32 Float32 String
import shapes

alias Circle = shapes.Circle

' The library's own square is not this one
function square( _ as Int64 ) as Int64
	return 1000
endfunction

class Triangle
	const corners = 3
	alias Side = UInt8
endclass

function Main( ) as Int32
	var c = Circle( 2.0 )
	std.io.println( "{} {} {}", shapes.area( shapes.unit ), c.area( ), c.twice( ).area( ) )
	std.io.println( "{} {} {}", shapes.answer( ), shapes.scopes( ), shapes.nested( ) )
	std.io.println( "{} {}", shapes.boxed( "x" ).value, shapes.apply( square, 3 ) )
	std.io.println( ( c + Circle( 3.0 ) ).area( ) )
	std.io.println( std.refl.typename( shapes.boxed( c ) ) )
	std.io.println( "{}", shapes.corners( Triangle ) )
	std.io.println( "{} {}", shapes.side( Triangle ), std.refl.typename( shapes.side( Triangle ) ) )
	var tile as shapes.Tile
	std.io.println( "{} {} {} {}", std.refl.typename( tile.edge ), std.refl.typename( shapes.Tile.Edge ), std.refl.typename( shapes.Tile.Size ), std.refl.typename( shapes.Box( of String ).Value ) )
	return 0
endfunction
