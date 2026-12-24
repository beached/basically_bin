' EXPECT: error std.refl.members can only be what a FOREACH loops over
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var v = std.refl.members( Point )
	return 0
endfunction
