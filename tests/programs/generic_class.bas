' EXPECT: exit 0
' OUTPUT: 2
' OUTPUT: 4
' OUTPUT: hi
' OUTPUT: a 5
' OUTPUT: 3
' OUTPUT: 1 3
' OUTPUT: 2
' OUTPUT: Stack( of Int64 )
' Generic classes: members, methods, recursion, arrays and aliases of them
class Stack( of T )
	private var items as T[]

	function Push( value as T )
		items.append( value )
	endfunction

	function pop( ) as T
		return items.pop( )
	endfunction

	function Count( ) as Int64
		return items.size( )
	endfunction

	function Bad( ) as Int64
		return items.Nonsense( )
	endfunction
endclass

class Pair( of A, B )
	var first as A
	var second as B

	function Pair( a as A, b as B )
		first = a
		second = b
	endfunction
endclass

class Node( of T )
	var value as T
	var children as Node( of T )[]

	function Node( v as T )
		value = v
	endfunction

	function Add( v as T )
		children.append( Node( of T )( v ) )
	endfunction

	function size( ) as Int64
		var n = 1
		foreach c in children
			n = n + c.size( )
		next
		return n
	endfunction
endclass

alias Names = Stack( of String )

function Total( s as Stack( of Int64 ) ) as Int64
	return s.Count( )
endfunction

function Main( ) as Int32
	var s as Stack( of Int64 )
	s.Push( 3 )
	s.Push( 4 )
	std.io.println( ( Total( s ) ) as String )
	std.io.println( ( s.pop( ) ) as String )
	var n = Names( )
	n.Push( "hi" )
	std.io.println( ( n.pop( ) ) as String )
	var p = Pair( of String, Int32 )( "a", 5 )
	std.io.println( "{} {}", p.first, p.second )
	var t = Node( of String )( "root" )
	t.Add( "x" )
	t.Add( "y" )
	std.io.println( ( t.size( ) ) as String )
	var a = Stack( of Int64 )[3]
	a[1].Push( 9 )
	std.io.println( "{} {}", a[1].Count( ), a.size( ) )
	var nested as Stack( of Pair( of Int32, Int32 ) )
	nested.Push( Pair( of Int32, Int32 )( 1, 2 ) )
	std.io.println( ( nested.pop( ).second ) as String )
	std.io.println( ( std.refl.typename( s ) ) as String )
	return 0
endfunction
