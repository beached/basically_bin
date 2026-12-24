' EXPECT: error Floating point literal is out of range
function Main( args as String[] ) as Int32
	var x = 1e400
	return 0
endfunction
