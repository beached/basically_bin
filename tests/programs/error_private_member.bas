' EXPECT: error The member variable Secret.value is PRIVATE to CLASS Secret
class Secret
	private var value = Int32( 1 )
endclass

function Main( args as String[] ) as Int32
	var s as Secret
	return s.value
endfunction
