' EXPECT: error Cannot compare Kind = Int64

enum Kind as UInt8
	a
	b = 5
	c
endenum

function Main( args as String[] ) as Int32
	if Kind.a = 0 then
		return 1
	endif
	return 0
endfunction
