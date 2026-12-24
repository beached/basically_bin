' EXPECT: error ENUM Kind: it is held as an integer of up to 64 bits, such as UInt8 or Int32, not Float32

enum Kind as Float32
	a
endenum

function Main( args as String[] ) as Int32
	return 0
endfunction
