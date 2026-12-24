' EXPECT: exit 0
' Copying copies each member, including members of class types, and
' Point( p ) is a copy
class Inner
	var value = Int32( 1 )
endclass

class Outer
	var inner as Inner
	var count = Int32( 2 )

	function Outer( )
	endfunction

	function Outer( n as Int32 )
		count = n
		inner.value = n * 10
	endfunction
endclass

function Main( ) as Int32
	var a = Outer( 3 )
	var b = Outer( a )
	var c = b
	c.inner.value = 99
	if b.count <> 3 or b.inner.value <> 30 or a.inner.value <> 30 or c.inner.value <> 99 then
		return 1
	endif
	return 0
endfunction
