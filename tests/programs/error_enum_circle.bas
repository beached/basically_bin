' EXPECT: error ENUM Kind: the number of one of its values uses the ENUM

enum Kind
	a
	b = Kind.a as Int32 + 3
endenum

function Main( args as String[] ) as Int32
	return 0
endfunction
