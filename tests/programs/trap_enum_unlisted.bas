' EXPECT: trap

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	var n = 3 + args.size( ) as Int32
	var k = n as Kind
	std.io.println( "{}", k )
	return 0
endfunction
