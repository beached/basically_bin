' EXPECT: error CONST bad is worked out while compiling, so it cannot use n, which is a variable
function Main( args as String[] ) as Int32
	var n = 2
	const bad = { 1, n }
	return 0
endfunction
