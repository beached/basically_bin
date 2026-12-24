' EXPECT: error a } on its own is written }}
' A } on its own is a precondition violation, found when compiling as the format is a literal
function Main( args as String[] ) as Int32
	std.io.println( "} {}", 1 )
	return 0
endfunction
