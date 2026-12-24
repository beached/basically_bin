' EXPECT: error In CLASS Person: the member variable name is a String, which C does not have.  CLASS Person is LAYOUT C, so its member variables can only be numbers, Booleans, Char8s, Bytes, Handles, LAYOUT C classes and fixed arrays of them
class Person layout c
	var age = 0
	var name as String
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
