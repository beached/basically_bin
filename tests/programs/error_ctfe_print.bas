' EXPECT: error CONST x cannot be worked out while compiling: it writes to standard output or error, reached from Show
' Printing cannot be done while compiling
function Show( ) as Int64
	std.io.println( "hi" )
	return 1
endfunction

const x = Show( )

function Main( args as String[] ) as Int32
	return 0
endfunction
