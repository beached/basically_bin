' EXPECT: error std.math.sqrt needs a floating point number or a vector of them, not a Int64
function Main( args as String[] ) as Int32
	var root = std.math.sqrt( 4 )
	return 0
endfunction
