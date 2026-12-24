' EXPECT: error This constructor of Token is PRIVATE to CLASS Token
class Token
	var id = Int64( 0 )

	private function Token( value as Int64 )
		id = value
	endfunction
endclass

function Main( args as String[] ) as Int32
	var t = Token( 1 )
	return 0
endfunction
