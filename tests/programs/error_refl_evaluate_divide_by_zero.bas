' EXPECT: error it reached a precondition violation (div.zero)
function Main( args as String[] ) as Int32
	return std.refl.evaluate( 10 / 0 ) as Int32
endfunction
