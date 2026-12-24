' EXPECT: error A negative literal cannot be a UInt8
function Main( args as String[] ) as Int32
	var x = UInt8( -1 )
	return 0
endfunction
