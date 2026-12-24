' EXPECT: exit 0
' OUTPUT: Int32 5 true
' OUTPUT: Box( of Float64 ) 5
' OUTPUT: false
' OUTPUT: two
' OUTPUT: 554
' OUTPUT: sBox( of Int64 )
' OUTPUT: 42
' OUTPUT: truefalse
' OUTPUT: 1Box( of Int32 )[]
' OUTPUT: true
' OUTPUT: false
' OUTPUT: 3
' Generic classes with type parameters, lambdas, conversions, namespaces and constants
class Box( of T )
	private var item as T
	private var log = function( _ as Int32 ) as String
		return std.refl.typename( T )
	endfunction

	function Box( v as T )
		item = v
	endfunction

	function Get( ) as T
		return item
	endfunction

	function Name( ) as String
		return log( 1 )
	endfunction

	function Same( other as Box( of T ) ) as Boolean where std.refl.valid( std.refl.value( T ) = std.refl.value( T ) )
		return item = other.item
	endfunction

	function Convert( U as Type const ) as Box( of U )
		return Box( of U )( item as U )
	endfunction

	operator as T
		return item
	endoperator
endclass

class Fixed( of T )
	var slots as T[const 4]

	operator []( n as Int64 ) as T
		return slots[n]
	endoperator

	operator []=( n as Int64, v as T )
		slots[n] = v
	endoperator
endclass

class Plain
	var x = 1
endclass

class Map( of K, V )
	private var keys as K[]
	private var values as V[]

	function Set( k as K, v as V )
		for i = 0 to keys.size( ) - 1
			if keys[i] = k then
				values[i] = v
				return
			endif
		next
		keys.append( k )
		values.append( v )
	endfunction

	function Get( k as K, fallback as V ) as V
		for i = 0 to keys.size( ) - 1
			if keys[i] = k then
				return values[i]
			endif
		next
		return fallback
	endfunction
endclass

namespace N
	class Q( of T )
		var v as T

		function Q( v as T )
			self.v = v
		endfunction
	endclass
endnamespace

class Holder
	var m as Map( of String, Box( of Int32 ) )
	var q = N.Q( of Int32 )( 4 )
endclass

function Make( T as Type const, v as T ) as Box( of T )
	return Box( of T )( v )
endfunction

function First( b ) as String
	return std.refl.typename( b )
endfunction

const Answer = Box( of Int32 )( 42 ).Get( )

function Main( ) as Int32
	var b = Box( of Int32 )( 5 )
	std.io.println( "{} {} {}", b.Name( ), b.Get( ), b.Same( Box( of Int32 )( 5 ) ) )
	var c = b.Convert( Float64 )
	std.io.println( "{} {}", std.refl.typename( c ), b as Int32 )
	var pb = Box( of Plain )( Plain( ) )
	std.io.println( std.refl.valid( pb.Same( pb ) ) as String )
	var f as Fixed( of String )
	f[2] = "two"
	std.io.println( f[2] + f[1] )
	var h as Holder
	h.m.Set( "a", b )
	h.m.Set( "a", Box( of Int32 )( 6 ) )
	std.io.println( "{}{}{}", h.m.Get( "a", b ).Get( ), h.m.Get( "z", b ).Get( ), h.q.v )
	std.io.println( Make( String, "s" ).Get( ) + First( Make( Int64, 3 ) ) )
	std.io.println( Answer as String )
	std.io.println( "{}{}", b is Box( of Int32 ), b is Box( of Int64 ) )
	var arr as Box( of Int32 )[]
	arr.append( b )
	std.io.println( "{}{}", arr.size( ), std.refl.typename( arr ) )
	std.io.println( std.refl.copyable( Box( of Int32 ) ) as String )
	std.io.println( std.refl.valid( Box( of Int32 )( "x" ) ) as String )
	var of = 3
	std.io.println( ( of ) as String )
	return 0
endfunction
