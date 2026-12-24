' EXPECT: error There is no library no_such_library
import no_such_library

function Main( args as String[] ) as Int32
	std.io.println( 1 )
	return 0
endfunction
