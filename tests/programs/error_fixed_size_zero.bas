' EXPECT: error must be at least 1, not 0
const empty = 2 - 2

function Main( args as String[] ) as Int32
	var a as Int32[const empty]
	return 0
endfunction
