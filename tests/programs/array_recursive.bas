' EXPECT: exit 0
' A class can hold an array of itself, as the elements are on the heap.
' Copies are deep, and destroying a tree destroys every node once
class Node
	var value = Int64( 0 )
	var children = Node[0]
	var armed = false

	function Node( )
	endfunction

	function Node( v as Int64 )
		value = v
	endfunction

	function ~Node( )
		if armed then
			precondition_violation( )
		endif
	endfunction

	function Add( child as Node )
		children.append( child )
	endfunction

	function sum( ) as Int64
		var total = value
		foreach c in children
			total = total + c.sum( )
		next
		return total
	endfunction

	function Count( ) as Int64
		var total = 1
		foreach c in children
			total = total + c.Count( )
		next
		return total
	endfunction
endclass

function Main( ) as Int32
	var leaf = Node( 3 )
	var mid = Node( 2 )
	mid.Add( leaf )
	mid.Add( leaf )
	var root = Node( 1 )
	root.Add( mid )
	root.Add( Node( 4 ) )
	if root.sum( ) <> 13 or root.Count( ) <> 5 then
		return 1
	endif
	' A copy shares nothing with the original
	var copy = root
	copy.children[0].children[1].value = 100
	copy.children.append( copy )
	if root.sum( ) <> 13 or copy.sum( ) <> 220 or copy.Count( ) <> 10 then
		return 2
	endif
	' An armed node deep in a tree that is disarmed before the tree dies
	copy.children[0].children[0].armed = true
	copy.children[0].children[0].armed = false
	return 0
endfunction
