' EXPECT: error \uD800 is not a Unicode scalar value
function Main( args as String[] ) as Int32
	var s = "\uD800"
	return 0
endfunction
