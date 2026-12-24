' EXPECT: error Names starting with __ are reserved for the prelude: __utf8proc_NFC
function Main( args as String[] ) as Int32
	var units as Char8[]
	var normalized = __utf8proc_NFC( units )
	return 0
endfunction
