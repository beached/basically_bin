' EXPECT: exit 0
' OUTPUT: 3 {1, 2, 0} FixedList( of Int64, 3 )
' OUTPUT: 1/3 1/1000 Ratio( of 1, 1000 )
' OUTPUT: 3/4 1/6 5/1
' OUTPUT: 1000 12 6
' OUTPUT: true false
' OUTPUT: small big
' OUTPUT: 8 Grid( of 2, 4 )
' A generic class can have numbers as well as types
const three = 3

class FixedList( of T, Size as Int64 const )
	var items as T[const Size]
	private var count = 0

	function add( value as T )
		items[count] = value
		count = count + 1
	endfunction

	function capacity( ) as Int64
		return Size
	endfunction
endclass

class Ratio( of Num as Int64 const, Den as Int64 const ) where Den > 0
	operator as String
		return std.format( "{}/{}", Num, Den )
	endoperator
endclass

alias Milli = Ratio( of 1, 1000 )

operator *( of A as Int64 const, B as Int64 const, C as Int64 const, D as Int64 const )( _ as Ratio( of A, B ), _ as Ratio( of C, D ) ) precedence 3 as Ratio( of A * C / std.math.gcd( A * C, B * D ), B * D / std.math.gcd( A * C, B * D ) )
	var result as Ratio( of A * C / std.math.gcd( A * C, B * D ), B * D / std.math.gcd( A * C, B * D ) )
	return result
endoperator

class Scaled( of Rep, Period )
	var count as Rep

	function per_second( ) as Int64
		return Period.Den / Period.Num
	endfunction

	function size( ) as String
		if Period.Den > 100 then
			return "small"
		endif
		return "big"
	endfunction
endclass

function Twice( n as Int64 ) as Int64
	return n * 2
endfunction

function Den( T as Type const ) as Int64
	return T.Den
endfunction

class Grid( of Rows as Int64 const, Columns as Int64 const )
	function cells( ) as Int64
		return Rows * Columns
	endfunction
endclass

function Main( ) as Int32
	var list as FixedList( of Int64, three )
	list.add( 1 )
	list.add( 2 )
	std.io.println( "{} {} {}", list.capacity( ), list.items, std.refl.typename( list ) )
	std.io.println( "{} {} {}", Ratio( of 1, three )( ), Milli( ), std.refl.typename( Milli ) )
	std.io.println( "{} {} {}", Ratio( of 1, 2 )( ) * Ratio( of 3, 2 )( ), Ratio( of 1, 2 )( ) * Ratio( of 1, 3 )( ), Ratio( of 10 / 2, 1 )( ) )
	var fast as Scaled( of Int64, Milli )
	var slow as Scaled( of Int64, Ratio( of 1, Twice( 6 ) ) )
	std.io.println( "{} {} {}", fast.per_second( ), slow.per_second( ), Den( Ratio( of 5, 6 ) ) )
	std.io.println( "{} {}", Ratio( of 1, 2 ) is Ratio( of 1, 1 + 1 ), std.refl.valid( Ratio( of 1, 0 )( ) ) )
	std.io.println( "{} {}", fast.size( ), slow.size( ) )
	var grid as Grid( of 2, 4 )
	std.io.println( "{} {}", grid.cells( ), std.refl.typename( grid ) )
	return 0
endfunction
