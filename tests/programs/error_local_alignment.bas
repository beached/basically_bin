' EXPECT: error Local alignment must be a positive constant power of two
function Main( args as String[] ) as Int32
	var foo as UInt8 align( 3 )
	return 0
endfunction
