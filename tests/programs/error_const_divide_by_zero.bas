' EXPECT: error CONST bad cannot be worked out while compiling: it reached a precondition violation (div.zero)
const bad = 10 / 0

function Main( args as String[] ) as Int32
	return bad as Int32
endfunction
