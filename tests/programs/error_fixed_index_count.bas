' EXPECT: error takes 2 indexes, one for each size
function Main( args as String[] ) as Int32
	var a as Int32[const 3, 2]
	a[1] = 1
	return 0
endfunction
