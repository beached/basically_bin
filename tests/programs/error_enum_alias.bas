' EXPECT: error K is another name for ENUM Kind, whose values are only named with its own: use Kind.a

enum Kind
	a
endenum

alias K = Kind

function Main( args as String[] ) as Int32
	var k = K.a
	return 0
endfunction
