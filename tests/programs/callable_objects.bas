' EXPECT: exit 0
' OUTPUT: 42
' OUTPUT: 7
' OUTPUT: 3
' OUTPUT: 15
' OUTPUT: 3
' OUTPUT: 3 0
' OUTPUT: 9
' OUTPUT: 2.25
' OUTPUT: 8
' OUTPUT: 10
' OUTPUT: show 1
' OUTPUT: show 2
' OUTPUT: 49 function Square
' OUTPUT: true false
' OUTPUT: done
' Objects of a CLASS with OPERATOR () are called like functions, and a
' FUNCTION's name is a value that calls it
alias refl = std.refl

class Adder
	var amount as Int64

	function Adder( a as Int64 )
		amount = a
	endfunction

	operator ()( value as Int64 ) as Int64
		return value + amount
	endoperator
endclass

' A call that changes self
class Counter
	var count = 0

	operator ()( ) as Int64
		count = count + 1
		return count
	endoperator
endclass

' A member variable holding a callable object
class Holder
	var add = Adder( 10 )
endclass

class IsEven
	operator ()( v as Int64 ) as Boolean
		return v % 2 = 0
	endoperator
endclass

function MakeAdder( n as Int64 ) as Adder
	return Adder( n )
endfunction

function Apply( f, value )
	return f( value )
endfunction

function CountIf( values, keep )
	var n = 0
	foreach v in values
		if keep( v ) then
			n = n + 1
		endif
	next
	return n
endfunction

' A read-only parameter is a copy when a call changes it
function UseTwice( c as Counter ) as Int64
	_ = c( )
	return c( ) + 1
endfunction

function Square( x as Int64 ) as Int64
	return x * x
endfunction

function Square( x as Float64 ) as Float64
	return x * x
endfunction

function Show( x )
	std.io.println( "show {}", x )
endfunction

namespace geo
	function Twice( x as Int64 ) as Int64
		return x * 2
	endfunction
endnamespace

alias Double = geo.Twice

' Calls f for each value.  RETURN of a call that gives no value gives none
function Each( values, f )
	foreach v in values
		f( v )
	next
endfunction

function Finish( f )
	return f( "done" )
endfunction

function Callable( f, value )
	return refl.valid( f( value ) )
endfunction

function Main( ) as Int32
	var add2 = Adder( 2 )
	std.io.println( add2( 40 ) as String )
	std.io.println( MakeAdder( 3 )( 4 ) as String )
	var c = Counter( )
	_ = c( )
	_ = c( )
	std.io.println( c( ) as String )
	var h = Holder( )
	std.io.println( h.add( 5 ) as String )
	std.io.println( CountIf( { 1, 2, 3, 4, 6 }, IsEven( ) ) as String )
	var fresh = Counter( )
	std.io.println( "{} {}", UseTwice( fresh ), fresh.count )
	' FUNCTION names as values: the call chooses the overload
	std.io.println( Apply( Square, 3 ) as String )
	std.io.println( Apply( Square, 1.5 ) as String )
	std.io.println( Apply( geo.Twice, 4 ) as String )
	std.io.println( Apply( Double, 5 ) as String )
	Each( { 1, 2 }, Show )
	var sq = Square
	std.io.println( "{} {}", sq( 7 ), refl.typename( sq ) )
	std.io.println( "{} {}", Callable( Square, 2 ), Callable( Square, "text" ) )
	Finish( std.io.println )
	return 0
endfunction
