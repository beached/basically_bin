' EXPECT: error a Handle cannot be a constant
' Its places are where they are in the running program
const trace = std.refl.stack_trace( )

function Main( args as String[] ) as Int32
	std.io.println( trace )
	return 0
endfunction
