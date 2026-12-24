' EXPECT: error Cannot compare Char8 = Int64.  Convert with AS
function Main( args as String[] ) as Int32
	var a = 97 as Char8
	if a = 97 then
		return 1
	endif
	return 0
endfunction
