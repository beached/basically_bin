' EXPECT: exit 0
' OUTPUT: Int32 42, Float64 1.5
' OUTPUT: String[] 2, Int32[const 4] 4
' OUTPUT: 0 0.0 [] 7
' OUTPUT: UInt8 255, UInt8 3
' OUTPUT: Int16: 1, Int16: a
' OUTPUT: Point, one type, two types Int32 String
' OUTPUT: 5 as Int8
' OUTPUT: Cell of 3 Int32, Cell of 4 Float64
' OUTPUT: lambda Int32 6
' OUTPUT: 3 UInt8
' OUTPUT: String, Int64[]
' T as Type const: a parameter that is a type.  It can be used in the later
' parameters, the result and the body, by other generic functions, member
' functions, constructors, overloads and lambdas
alias refl = std.refl
alias Small = UInt8

class Point
	var x = 1.5
endclass

function Read( T as Type const, text as String ) as T
	var value as T
	if not std.numeric.from_chars( text, value ).ok( ) then
		precondition_violation( )
	endif
	return value
endfunction

function Zero( T as Type const ) as T
	return T( )
endfunction

function Describe( T as Type const, value as T ) as String
	return refl.typename( T ) + " " + value as String
endfunction

function Count( T as Type const, values as T ) as String
	return refl.typename( T ) + " " + values.size( ) as String
endfunction

' With an untyped parameter, and a pack
function Labelled( T as Type const, value ) as String
	return refl.typename( T ) + ": " + value as String
endfunction

function Total( T as Type const, ...values ) as T
	var result as T
	foreach v in values
		result = result + v as T
	next
	return result
endfunction

' Overloads by the number of types
function Names( _ as Type const ) as String
	return "one type"
endfunction

function Names( T as Type const, U as Type const ) as String
	return "two types " + refl.typename( T ) + " " + refl.typename( U )
endfunction

class Cell
	var size = 0
	var name = ""

	' The type does not have to be the first argument
	function Cell( count as Int64, T as Type const )
		size = count
		name = refl.typename( T )
	endfunction

	function Text( ) as String
		return "Cell of " + size as String + " " + name
	endfunction

	function As_( T as Type const ) as String
		return size as T as String + " " + refl.typename( T )
	endfunction

	function Same( T as Type const ) as String
		return As_( T )
	endfunction
endclass

function Tripled( T as Type const, value as T ) as String
	var triple = function( n as T ) ( n * ( 3 as T ) )
	return "lambda " + refl.typename( T ) + " " + triple( value ) as String
endfunction

' Passes its type on
function Forward( T as Type const, text as String ) as String
	return Describe( T, Read( T, text ) )
endfunction

function Main( ) as Int32
	std.io.println( "{}, {}", Forward( Int32, "42" ), Forward( Float64, "1.5" ) )
	var fixed as Int32[const 4]
	std.io.println( "{}, {}", Count( String[], { "a", "b" } ), Count( Int32[const 4], fixed ) )
	std.io.println( "{} {} [{}] {}", Zero( Int64 ), Zero( Float64 ), Zero( String ), Zero( Int32[] ).size( ) + 7 )
	std.io.println( "{}, {}", Describe( Small, 255 ), Describe( refl.typeof( 3 as Small ), 3 ) )
	std.io.println( "{}, {}", Labelled( Int16, 1 ), Labelled( Int16, "a" ) )
	std.io.println( "{}, {}, {}", refl.typename( refl.typeof( Zero( Point ) ) ), Names( Int8 ), Names( Int32, String ) )
	std.io.println( "{} as {}", Total( Int8, 2, 3 ), refl.typename( Total( Int8, 1 ) ) )
	std.io.println( "{}, {}", Cell( 3, Int32 ).Text( ), Cell( 4, Float64 ).Text( ) )
	std.io.println( Tripled( Int32, 2 ) )
	std.io.println( Cell( 3, Int32 ).Same( UInt8 ) )
	var list = { 1, 2 }
	std.io.println( "{}, {}", refl.typename( String ), refl.typename( refl.typeof( Zero( refl.typeof( list[0] )[] ) ) ) )
	return 0
endfunction
