' EXPECT: error {:x} is for argument 0, whose type is String, but +, #, 0 and a type are for numbers
' x, X, o and b are for integers, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "{:x}", "text" )
	return 0
endfunction
