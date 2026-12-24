' EXPECT: error ENUM Kind: the number of a has to be an integer constant

enum Kind
	a = 1.5
endenum

function Main( args as String[] ) as Int32
	return 0
endfunction
