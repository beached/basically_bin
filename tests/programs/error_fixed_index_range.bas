' EXPECT: error Index 3 is out of range
function Main( args as String[] ) as Int32
	var a as Int32[const 3]
	a[3] = 1
	return 0
endfunction
