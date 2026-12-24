' EXPECT: error so it needs a member variable
class U layout union
endclass

function Main( args as String[] ) as Int32
	var u as U
	return 0
endfunction
