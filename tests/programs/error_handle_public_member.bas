' EXPECT: error In CLASS Wrapped: the member variable file is a Handle, which is unsafe, so it must be PRIVATE
class Wrapped
	var file as Handle
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
