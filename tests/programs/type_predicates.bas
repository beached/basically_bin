' EXPECT: exit 0
' OUTPUT: true true false
' OUTPUT: true false
' OUTPUT: smaller 1, no order
' OUTPUT: true false true
' OUTPUT: number text other
' OUTPUT: 8 1
' OUTPUT: false false true
' OUTPUT: true false
' Predicates: functions that answer a question about a type.  When types alone
' decide one, so does an IF on it, and the branch not taken is not checked
alias refl = std.refl

class Point
	var x = 1.5
endclass

' Has no default constructor, which std.refl.value does not need
class Weight
	var grams as Int64

	function Weight( g as Int64 )
		grams = g
	endfunction

	function Heavier( other as Weight ) as Boolean
		return grams > other.grams
	endfunction
endclass

function IsOrdered( T as Type const ) as Boolean
	return refl.valid( refl.value( T ) < refl.value( T ) )
endfunction

function HasHeavier( T as Type const ) as Boolean
	return refl.valid( refl.value( T ).Heavier( refl.value( T ) ) )
endfunction

' A predicate of predicates, with more than one type
function OrderedAndSame( T as Type const, U as Type const ) as Boolean
	alias First = T
	const ordered = IsOrdered( First )
	return ordered and IsOrdered( U ) and refl.typename( T ) = refl.typename( U )
endfunction

function IsNumber( T as Type const ) as Boolean
	if refl.valid( refl.value( T ) * refl.value( T ) ) then
		return true
	elseif refl.isclass( T ) then
		return false
	endif
	return false
endfunction

function Smaller( a, b ) as String
	if IsOrdered( refl.typeof( a ) ) then
		if a < b then
			return "smaller " + a as String
		endif
		return "smaller " + b as String
	else
		return "no order"
	endif
endfunction

function Kind( value ) as String
	if IsNumber( refl.typeof( value ) ) then
		return "number"
	elseif not IsNumber( refl.typeof( value ) ) and IsOrdered( refl.typeof( value ) ) then
		return "text"
	endif
	return "other"
endfunction

' Not decided by types alone, so it is worked out by running it
function HasLongName( T as Type const ) as Boolean
	var name = refl.typename( T )
	return name.size( ) > 5
endfunction

function Broken( n as Int64 const ) as Int64
	if refl.can_evaluate( n ) then
		return "text"
	endif
	return n
endfunction

function Main( args as String[] ) as Int32
	std.io.println( "{} {} {}", IsOrdered( Int32 ), IsOrdered( String ), IsOrdered( Point ) )
	std.io.println( "{} {}", HasHeavier( Weight ), HasHeavier( Point ) )
	var p as Point
	std.io.println( "{}, {}", Smaller( 2, 1 ), Smaller( p, p ) )
	std.io.println( "{} {} {}", OrderedAndSame( Int32, Int32 ), OrderedAndSame( Int32, Int64 ), OrderedAndSame( String, String ) )
	std.io.println( "{} {} {}", Kind( 1 ), Kind( "a" ), Kind( p ) )
	' A constant, so it can be a fixed array's size
	const size = refl.evaluate( IsOrdered( Int8 ) )
	var chosen as Int32[const 8]
	std.io.println( "{} {}", chosen.size( ), if_true( size ) )
	' A function made for a constant that does not check, asked about twice
	std.io.println( "{} {} {}", refl.valid( Broken( 5 ) ), refl.valid( Broken( 5 ) ), refl.valid( Broken( args.size( ) ) ) )
	const long = HasLongName( Float64 )
	const short = HasLongName( Int8 )
	std.io.println( "{} {}", long, short )
	return 0
endfunction

function if_true( value as Boolean ) as Int64
	if value then
		return 1
	endif
	return 0
endfunction
