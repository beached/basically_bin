' EXPECT: error {:x} is for argument 0, whose type is Float64, but x, X, o and b are for integers
' A float has no hexadecimal, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "{:x}", 1.5 )
	return 0
endfunction
