' EXPECT: error Kind is an ENUM, which has no arithmetic: Kind + Int64

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = Kind.a + 1
	return 0
endfunction
