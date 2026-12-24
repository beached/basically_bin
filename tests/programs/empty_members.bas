' EXPECT: exit 0
' OUTPUT: 1 2 3 3 1
' OUTPUT: 7 tag
' OUTPUT: gone
' OUTPUT: gone
' OUTPUT: gone
' A member variable that holds nothing takes no space.  The driver test checks
' the sizes of the classes
class Empty
endclass

class Tag( of T )
	function name( ) as String
		return "tag"
	endfunction
endclass

class Nested
	var a as Empty
	var b as Tag( of Int64 )
endclass

class Noisy
	function ~Noisy( )
		std.io.println( "gone" )
	endfunction
endclass

class Number
	var before as Empty
	var x as Int64
	var tag as Tag( of String )
	var same as Tag( of String )
	var nested as Nested
	var many as Empty[const 5]

	function Number( x as Int64 )
		self.x = x
	endfunction
endclass

class Ended
	var ends as Noisy
	var x as Int64

	function Ended( x as Int64 )
		self.x = x
	endfunction
endclass

class Flag
	var before as Empty
	var x as UInt8
	var after as Nested

	function Flag( )
		x = 1 as UInt8
	endfunction
endclass

function Main( ) as Int32
	var numbers as Number[]
	var ended as Ended[]
	for i = 1 to 4
		numbers.append( Number( i ) )
		ended.append( Ended( i ) )
	next
	var flags = Flag[3]
	foreach n in numbers
		std.io.print( "{} ", n.x )
	next
	std.io.println( "{} {}", ended[2].x, flags[2].x )
	numbers[1].x = 7
	std.io.println( "{} {}", numbers[1].x, numbers[1].nested.b.name( ) )
	return 0
endfunction
