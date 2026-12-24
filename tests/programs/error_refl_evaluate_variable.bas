' EXPECT: error std.refl.evaluate's expression is worked out while compiling, so it cannot use v, which is a variable
function Main( args as String[] ) as Int32
	var v = 2
	return std.refl.evaluate( v + 1 ) as Int32
endfunction
