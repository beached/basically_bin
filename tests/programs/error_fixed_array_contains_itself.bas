' EXPECT: error CLASS Bad contains itself
' A fixed array is in place at any depth, other arrays are on the heap
class Ring
	var a as Ring[const 2][]
	var b as Ring[][const 2]
endclass

class Bad
	var a as Bad[const 2]
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
