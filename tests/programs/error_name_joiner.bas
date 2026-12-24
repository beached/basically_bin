' EXPECT: error U+200D cannot be in a name
' A name with something it cannot have
function Main( args as String[] ) as Int32
	var a‍b = 1
	return 0
endfunction
