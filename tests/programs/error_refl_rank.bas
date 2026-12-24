' EXPECT: error std.refl.rank needs an array type, not Point
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var v = std.refl.rank( Point )
	return 0
endfunction
