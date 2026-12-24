' EXPECT: exit 0
' OUTPUT: 7 b
' OUTPUT: ordered 3, copied Point, moved Slot
' OUTPUT: integer, other, exactly Int64
' OUTPUT: true false false
' OUTPUT: true false true false
' OUTPUT: sum 6, joined
' OUTPUT: 1.5+2.5
' OUTPUT: long, short
' OUTPUT: here, 4 where
' OUTPUT: from number, from text
' WHERE: a function can only be chosen when its condition is TRUE for the
' types of the call.  Of two that match as well, one with a WHERE is chosen
alias refl = std.refl

class Point
	var x = 1.5
endclass

' Holds a Handle, so it can only be moved
class Slot
	private var h as Handle
endclass

function IsOrdered( T as Type const ) as Boolean
	return refl.valid( refl.value( T ) < refl.value( T ) )
endfunction

function IsInteger( T as Type const ) as Boolean
	return refl.valid( refl.value( T ) & refl.value( T ) )
endfunction

function Largest( T as Type const, a as T, b as T ) as T where IsOrdered( T )
	if a < b then
		return b
	endif
	return a
endfunction

' The fallback, and versions for types with a property
function Describe( value ) as String
	return "moved " + refl.typename( value )
endfunction

function Describe( value ) as String where refl.copyable( refl.typeof( value ) ) and not IsOrdered( refl.typeof( value ) )
	return "copied " + refl.typename( value )
endfunction

function Describe( value ) as String where IsOrdered( refl.typeof( value ) )
	return "ordered " + value as String
endfunction

function Kind( _ as Type const ) as String
	return "other"
endfunction

function Kind( T as Type const ) as String where IsInteger( T ) and not( T is Int64 )
	return "integer"
endfunction

function Kind( T as Type const ) as String WHERE T is Int64
	return "exactly Int64"
endfunction

' Conditional member functions, constructors and operators
class Box
	var text = ""

	function Box( value ) where IsInteger( refl.typeof( value ) )
		text = "from number"
	endfunction

	function Box( value ) where refl.typeof( value ) is String
		text = "from text"
	endfunction

	function Only( value ) as Boolean where IsOrdered( refl.typeof( value ) )
		return true
	endfunction
endclass

operator +( a, b ) as String where refl.typeof( a ) is Point and refl.typeof( b ) is Point
	return a.x as String + "+" + b.x as String
endoperator

' With a pack
function Join( ...values ) as String where refl.valid( Add( ...values ) )
	return "sum " + Add( ...values ) as String
endfunction

function Join( ..._ ) as String
	return "joined"
endfunction

function Add( a, b, c )
	return a * b * c
endfunction

' Not decided by types alone, so it is run
function HasLongName( T as Type const ) as Boolean
	var name = refl.typename( T )
	return name.size( ) > 5
endfunction

function Length( T as Type const ) as String where HasLongName( T )
	return "long"
endfunction

function Length( _ as Type const ) as String
	return "short"
endfunction

' Without types: the version that cannot be called is not checked
function Host( ) as String where std.target.os = "nowhere"
	return NotDeclaredAnywhere( )
endfunction

function Host( ) as String where std.target.os <> "nowhere"
	return "here"
endfunction

function Main( ) as Int32
	std.io.println( "{} {}", Largest( Int32, 3, 7 ), Largest( String, "a", "b" ) )
	var p as Point
	var s as Slot
	std.io.println( "{}, {}, {}", Describe( 3 ), Describe( p ), Describe( s ) )
	std.io.println( "{}, {}, {}", Kind( UInt8 ), Kind( Point ), Kind( Int64 ) )
	var b = Box( 1 )
	std.io.println( "{} {} {}", refl.valid( b.Only( 1 ) ), refl.valid( b.Only( p ) ), refl.valid( Largest( Point, p, p ) ) )
	std.io.println( "{} {} {} {}", refl.copyable( Point[] ), refl.copyable( Slot ), refl.copyable( Handle ), refl.copyable( Slot[const 2] ) )
	std.io.println( "{}, {}", Join( 1, 2, 3 ), Join( 1, "a" ) )
	var q as Point
	q.x = 2.5
	std.io.println( p + q )
	std.io.println( "{}, {}", Length( Float64 ), Length( Int8 ) )
	' WHERE is only a keyword at the end of a declaration
	var where = 4
	std.io.println( "{}, {} where", Host( ), where )
	std.io.println( "{}, {}", b.text, Box( "x" ).text )
	return 0
endfunction
