' EXPECT: error There is no conversion from Char8 to String
' A Char8 is a unit of UTF-8, not a number or text
function Main( args as String[] ) as Int32
	var s = ( 65 as Char8 ) as String
	return 0
endfunction
