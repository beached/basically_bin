' EXPECT: error cannot have a value
class U layout union
	var a = 5
endclass

function Main( args as String[] ) as Int32
	var u as U
	return 0
endfunction
