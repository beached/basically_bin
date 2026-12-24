' EXPECT: error CONST bad is worked out while compiling, so it cannot use s, which is a variable
function Main( args as String[] ) as Int32
	var s = "run"
	const bad = s + "x"
	return 0
endfunction
