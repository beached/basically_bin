' EXPECT: error An element of CLASS Points is changed, but it has no OPERATOR []= taking the same indices and a Point
class Point
	var x = Int64( 0 )
endclass

class Points
	var items = Point[2]

	operator []( index as Int64 ) as Point
		return items[index]
	endoperator
endclass

function Main( args as String[] ) as Int32
	var ps as Points
	ps[0].x = 1
	return 0
endfunction
