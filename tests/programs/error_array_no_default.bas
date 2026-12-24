' EXPECT: error Point[] needs constructor arguments, as CLASS Point has no constructor that takes no arguments
class Point
	var x = Int64( 0 )

	function Point( a as Int64 )
		x = a
	endfunction
endclass

function Main( args as String[] ) as Int32
	var ps = Point[2]
	return 0
endfunction
