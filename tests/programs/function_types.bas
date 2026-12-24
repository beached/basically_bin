' EXPECT: exit 0
' OUTPUT: 77
' OUTPUT: Int64Int64Float64Int64
' OUTPUT: Pair( of String, Int64 )a
' OUTPUT: 21
' OUTPUT: any, array of Int64, stack of Int64, string
' OUTPUT: 7Sorted( of Int64 )
' OUTPUT: truefalse
' OUTPUT: Stack( of Float64 )7.0
' OUTPUT: 12
' OUTPUT: 0array of Int32Int64
' OUTPUT: true45
' OUTPUT: Stack( of Pair( of Int64, Int8 ) )
' OUTPUT: falsetrue
' OUTPUT: Stack( of Int32 )
' FUNCTION Name( of T ): types worked out from a call's arguments
class Stack( of T )
	private var items as T[]

	function Stack( )
	endfunction

	function Stack( of U )( other as Stack( of U ) )
		foreach i in other.all( )
			items.append( i as T )
		next
	endfunction

	function Push( value as T )
		items.append( value )
	endfunction

	function all( ) as T[]
		return items
	endfunction

	function Zip( of U )( other as Stack( of U ) ) as Stack( of Pair( of T, U ) )
		var r as Stack( of Pair( of T, U ) )
		var theirs = other.all( )
		for i = 0 to items.size( )
			r.Push( Pair( of T, U )( items[i], theirs[i] ) )
		next
		return r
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

class Sorted( of T ) where IsOrdered( T )
	var items as T[]
endclass

function IsOrdered( T as Type const ) as Boolean
	return std.refl.valid( std.refl.value( T ) < std.refl.value( T ) )
endfunction

function Total( of T )( s as Stack( of T ) ) as T
	var t = T( )
	foreach i in s.all( )
		t = t + i
	next
	return t
endfunction

function Same( of T )( _ as T, _ as T ) as String
	return std.refl.typename( T )
endfunction

function MakePair( of A, B )( a as A, b as B ) as Pair( of A, B )
	return Pair( of A, B )( a, b )
endfunction

function Swap( of T )( a as T mutable, b as T mutable )
	var t = a
	a = b
	b = t
endfunction

function Kind( _ ) as String
	return "untyped"
endfunction

function Kind( of T )( _ as T ) as String
	return "any"
endfunction

function Kind( of T )( _ as T[] ) as String
	return "array of " + std.refl.typename( T )
endfunction

function Kind( of T )( _ as Stack( of T ) ) as String
	return "stack of " + std.refl.typename( T )
endfunction

function Kind( _ as String ) as String
	return "string"
endfunction

function Sort( of T )( _ as T[] ) as Sorted( of T ) where IsOrdered( T )
	return Sorted( of T )( )
endfunction

function Sort( of T )( _ as T[] ) as Int32
	return 7
endfunction

function Has( of T )( xs as T[], x as T ) as Boolean
	foreach i in xs
		if i = x then
			return true
		endif
	next
	return false
endfunction

function Convert( U as Type const, of2 as Int32 ) as U
	return of2 as U
endfunction

function Retype( of T )( U as Type const, s as Stack( of T ) ) as Stack( of U )
	return Stack( of U )( s )
endfunction

function Map( of T )( xs as T[], f ) as Int64
	var n = 0 as Int64
	foreach x in xs
		n = n + f( x )
	next
	return n
endfunction

function Fixed( of T )( x as T[const 3] ) as T
	return x[2]
endfunction

function Count( of T )( ..._ as T ) as String
	return std.refl.typename( T )
endfunction

operator =( of T )( a as Stack( of T ), b as Stack( of T ) ) as Boolean
	return a.all( ).size( ) = b.all( ).size( )
endoperator

function Later( of T )( _ as T, n as Int32 = 4 ) as Int32
	return n
endfunction

namespace N
	function Id( of T )( x as T ) as T
		return x
	endfunction
endnamespace

alias Sum = Total

function Main( ) as Int32
	var s as Stack( of Int64 )
	s.Push( 3 )
	s.Push( 4 )
	std.io.println( "{}{}", Total( s ), Sum( s ) )
	var x = 5 as Int64
	std.io.println( Same( x, 1 ) + Same( 1, x ) + Same( 1.5, 2.5 ) + Same( 1, 2 ) )
	var p = MakePair( "a", 2 )
	std.io.println( std.refl.typename( p ) + p.first )
	var a = 1
	var b = 2
	Swap( a, b )
	std.io.println( "{}{}", a, b )
	std.io.println( "{}, {}, {}, {}", Kind( 1 ), Kind( { 1, 2 } ), Kind( s ), Kind( "s" ) )
	var np = { Pair( of Int32, Int32 )( 1, 2 ) }
	std.io.println( "{}{}", Sort( np ), std.refl.typename( Sort( { 1, 2 } ) ) )
	std.io.println( "{}{}", Has( { 1, 2 }, 2 ), Has( {}, x ) )
	std.io.println( "{}{}", std.refl.typename( Retype( Float64, s ) ), Total( Retype( Float64, s ) ) )
	var twice = function( v )
		return v * 2
	endfunction
	std.io.println( Map( { 1, 2, 3 }, twice ) as String )
	var f as Int32[const 3]
	std.io.println( "{}{}{}", Fixed( f ), Kind( f ), Count( 1, x ) )
	std.io.println( "{}{}{}", s = s, Later( "x" ), N.Id( 5 ) )
	std.io.println( std.refl.typename( s.Zip( Retype( Int8, s ) ) ) )
	std.io.println( "{}{}", std.refl.valid( Total( 3 ) ), std.refl.valid( Total( s ) ) )
	std.io.println( std.refl.typename( s as Stack( of Int32 ) ) )
	return 0
endfunction
