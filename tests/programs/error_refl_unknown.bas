' EXPECT: error std.refl.sizeof is not a reflection query
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var v = std.refl.sizeof( p )
	return 0
endfunction
