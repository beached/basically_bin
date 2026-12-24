' EXPECT: error CLASS Wrapped: its copy constructor must be UNSAFE, as it copies what a Handle refers to
class Wrapped
	private var file as Handle

	function Wrapped( )
	endfunction

	function Wrapped( other as Wrapped )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var f as Wrapped
	return 0
endfunction
