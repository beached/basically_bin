' EXPECT: error ENUM Kind has no value d

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = Kind.d
	return 0
endfunction
