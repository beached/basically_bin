' EXPECT: error needs 3 elements, but the array literal has 2
function Main( args as String[] ) as Int32
	var a = { 1, 2 } as Int32[const 3]
	return 0
endfunction
