' EXPECT: error {:+} is for argument 0, whose type is String, but +, #, 0 and a type are for numbers
' + is for numbers, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "{:+}", "text" )
	return 0
endfunction
