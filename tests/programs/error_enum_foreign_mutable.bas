' EXPECT: error the parameter k is a Kind, which cannot be passed to a LIB function, which could give it a number

enum Kind
	a
endenum

declare function f lib "c" ( k as Kind mutable )

function Main( args as String[] ) as Int32
	return 0
endfunction
