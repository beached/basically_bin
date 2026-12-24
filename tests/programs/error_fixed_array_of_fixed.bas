' EXPECT: error The elements of a fixed array cannot be fixed arrays
' Fixed arrays have more sizes instead
function Main( args as String[] ) as Int32
	var a as Int32[const 2][const 3]
	return 0
endfunction
