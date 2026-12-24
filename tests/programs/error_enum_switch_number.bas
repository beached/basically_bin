' EXPECT: error A CASE value needs Kind but has Int64

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var k = Kind.a
	switch k
		case 0
			return 1
		default
			return 3
	endswitch
	return 0
endfunction
