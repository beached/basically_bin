' EXPECT: error {:.2} is for argument 0, whose type is Int64, but an integer has no precision or e
' A precision is for floats and text, not integers, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "{:.2}", 5 )
	return 0
endfunction
