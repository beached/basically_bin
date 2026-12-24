' EXPECT: error In CLASS C: the member variable k is a Kind

enum Kind
	a
endenum

class C layout c
	public var k as Kind
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
