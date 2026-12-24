' EXPECT: error → (U+2192) cannot be in a name
' A name with something it cannot have
function Main( args as String[] ) as Int32
	var x→y = 1
	return 0
endfunction
