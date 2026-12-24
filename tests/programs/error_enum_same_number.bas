' EXPECT: error ENUM Kind: a and c are the same number.  For another name, use CONST c = Kind.a

enum Kind
	a = 1
	b = 0
	c
endenum

function Main( args as String[] ) as Int32
	return 0
endfunction
