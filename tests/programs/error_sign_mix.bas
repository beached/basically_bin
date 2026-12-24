' EXPECT: error Cannot combine Int32 + UInt32
function Main( args as String[] ) as Int32
	var a = Int32( 1 )
	var b = UInt32( 2 )
	return a + b
endfunction
