' EXPECT: error Char8 has no arithmetic: Char8 + Char8.  Convert it with AS
function Main( args as String[] ) as Int32
	var a = 97 as Char8
	var b = a + a
	return 0
endfunction
