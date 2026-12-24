' EXPECT: error Array alignment must be a positive constant power of two
function Main( args as String[] ) as Int32
	var values = Byte[64] align( 24 )
	return 0
endfunction
