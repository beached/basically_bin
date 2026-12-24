' EXPECT: error std.refl.members needs a CLASS, not Int64
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	foreach m in std.refl.members( Int64 )
	next
	return 0
endfunction
