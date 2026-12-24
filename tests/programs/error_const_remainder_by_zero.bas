' EXPECT: error it reached a precondition violation (div.zero)
function Main( args as String[] ) as Int32
	const bad = 1 + 10 % (3 - 3)
	return bad as Int32
endfunction
