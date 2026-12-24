' EXPECT: error a { does not end with }
' A { that does not end is a precondition violation, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "open {", 1 )
	return 0
endfunction
