' EXPECT: error A constructor's Pre cannot read self or its members
class Bad
	var n = Int32( 0 )

	function Bad( x as Int32 )
		Pre( n >= 0 )
		n = x
	endfunction
endclass

function Main( args as String[] ) as Int32
	var b = Bad( 1 )
	return b.n
endfunction
