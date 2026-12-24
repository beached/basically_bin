' EXPECT: error Unknown escape \q in a string literal
function Main( args as String[] ) as Int32
	var s = "\q"
	return 0
endfunction
