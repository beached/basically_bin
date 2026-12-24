' EXPECT: error NAMESPACE maths is library maths's
import maths

namespace maths
endnamespace

function Main( args as String[] ) as Int32
	std.io.println( 1 )
	return 0
endfunction
