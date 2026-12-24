' EXPECT: error Arrays have no method Length
function Main( args as String[] ) as Int32
	var a = {1, 2, 3}
	return a.Length( ) as Int32
endfunction
