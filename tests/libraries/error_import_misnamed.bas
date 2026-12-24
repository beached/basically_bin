' EXPECT: error Library misnamed can only have names in NAMESPACE misnamed, not other
import misnamed

function Main( args as String[] ) as Int32
	std.io.println( 1 )
	return 0
endfunction
