' EXPECT: trap
' Destroying a node destroys its children, and theirs
class Node
	var children = Node[0]
	var armed = false

	function ~Node( )
		if armed then
			precondition_violation( )
		endif
	endfunction
endclass

function Main( ) as Int32
	if true then
		var root as Node
		root.children.resize( 2 )
		root.children[1].children.resize( 1 )
		root.children[1].children[0].armed = true
	endif
	return 0
endfunction
