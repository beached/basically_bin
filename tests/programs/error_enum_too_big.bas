' EXPECT: error ENUM Kind: the number of b does not fit in UInt8

enum Kind as UInt8
	a = 255
	b
endenum

function Main( args as String[] ) as Int32
	return 0
endfunction
