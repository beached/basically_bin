' EXPECT: error SWITCH on ENUM Kind has no CASE for Kind.b, Kind.c.  Add them, or a DEFAULT

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = Kind.a
	switch k
		case Kind.a
			return 1
	endswitch
	return 0
endfunction
