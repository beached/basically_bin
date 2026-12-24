' EXPECT: error CLASS Node contains itself
class Node
	var kids as Node[const 2]
endclass

function Main( args as String[] ) as Int32
	var n = Node( )
	return 0
endfunction
