' EXPECT: error NAMESPACE std is the standard library's, so nothing else can add names to it
namespace std.io
	function shout( )
	endfunction
endnamespace

function Main( args as String[] ) as Int32
	return 0
endfunction
