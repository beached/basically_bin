' EXPECT: error Cannot assign a 256-byte-aligned array buffer to a 128-byte-aligned array buffer
function Main( args as String[] ) as Int32
	var bytes = Byte[64] align( 128 )
	var other = Byte[64] align( 256 )
	bytes = other
	return 0
endfunction
