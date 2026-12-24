' EXPECT: error There is no conversion from Byte to Int32.  Write a FUNCTION for it
function Main( args as String[] ) as Int32
	var b = 1 as UInt8 as Byte
	return b as Int32
endfunction
