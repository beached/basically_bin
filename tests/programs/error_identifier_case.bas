' EXPECT: error count is not declared
' Identifiers are case sensitive
function Main( args as String[] ) as Int32
	var Count = 1
	return count
endfunction
