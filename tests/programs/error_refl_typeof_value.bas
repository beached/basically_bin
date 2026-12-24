' EXPECT: error std.refl.typeof gives a type, so it is used where a type is written
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var v = std.refl.typeof( p )
	return 0
endfunction
