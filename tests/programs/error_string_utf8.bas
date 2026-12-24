' EXPECT: error A string literal is not valid UTF-8
function Main( args as String[] ) as Int32
	var s = "\xFF"
	return 0
endfunction
