' EXPECT: error {1} is argument 1, but there is only 1 argument
' An index past the last argument is a precondition violation, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "{0} {1}", 1 )
	return 0
endfunction
