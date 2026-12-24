' EXPECT: error std.refl.member( value, m ) needs m to be the variable of a FOREACH over std.refl.members
class Point
	var x = 1.5
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var v = std.refl.member( p, p )
	return 0
endfunction
