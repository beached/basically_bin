' EXPECT: error it reached a precondition violation (as.range)
const big = 300
const bad = big as Int8

function Main( args as String[] ) as Int32
	return bad as Int32
endfunction
