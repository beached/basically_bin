' EXPECT: error The assignment needs Kind but has Int64

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = Kind.a
	k = 5
	return 0
endfunction
