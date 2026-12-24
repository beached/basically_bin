' EXPECT: error 4 is not the number of a value of ENUM Kind

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = 4 as Kind
	return 0
endfunction
