' EXPECT: error ENUM Kind: a is declared twice

enum Kind
	a
	a
endenum

function Main( args as String[] ) as Int32
	return 0
endfunction
