' EXPECT: error Kind.b is in more than one CASE

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = Kind.a
	switch k
		case Kind.a to Kind.b
			return 1
		case Kind.b
			return 2
		default
			return 3
	endswitch
	return 0
endfunction
