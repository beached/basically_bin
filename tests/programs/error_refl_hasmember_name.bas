' EXPECT: error std.refl.hasmember needs the member's name as text
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var name = "x"
	var v = std.refl.hasmember( p, name )
	return 0
endfunction
