' EXPECT: exit 0
' OUTPUT: 5 Int64
' OUTPUT: 7 9 3
' OUTPUT: 3 a String
' OUTPUT: Int64 String Stack( of String )
' OUTPUT: 12 0
' OUTPUT: 1.5 Float64
' OUTPUT: true false
' OUTPUT: 4 Int32
' OUTPUT: 0 0 0 Int64[]
' OUTPUT: 8 30
' OUTPUT: 41 Int64
' OUTPUT: 6 6
' OUTPUT: 11
' ALIASes in classes: used by name inside, and as Class.Name outside
class Counter
	' These can use what is declared after them
	alias History = Value[]
	alias Value = Int64
	private alias Hidden = Int64

	const start = 5 as Value
	var value as Value
	private var past as History

	function Counter( )
		value = start
	endfunction

	function add( by as Value ) as Value
		past.append( value )
		value = value + by
		var twice = function( x as Value ) x + ( 0 as Hidden )
		return twice( value )
	endfunction

	function history( ) as History
		return past
	endfunction
endclass

class Stack( of T )
	alias Element = T
	alias Items = Element[]
	alias Same = Stack( of T )
	alias Pair = T[const 2]
	const limit = 3

	private var items as Items

	function push( x as Element )
		items.append( x )
	endfunction

	function top( ) as Element
		return items[items.size( ) - 1]
	endfunction

	function copy( ) as Same
		var result = Same( )
		foreach x in items
			result.push( x )
		next
		return result
	endfunction
endclass

class Point
	alias Axis = Float64
	var x = 1.5 as Axis
	var y as Axis
endclass

class Ruler
	alias Duration = Int32
	alias Where = Point
	alias Marks = Stack( of Duration )
	const longest = 11
endclass

class Clock
	alias Rules = Ruler
endclass

alias Texts = Stack( of String )

' What a type parameter's class calls its types
function Zero( T as Type const ) as T.Element
	return T.Element( )
endfunction

function Last( of S )( stack as S, other as S.Element ) as S.Element
	return other + stack.top( )
endfunction

function HasElement( T as Type const ) as Boolean
	return std.refl.valid( std.refl.value( T.Element ) )
endfunction

function Mark( T as Type const ) as T.Rules.Duration
	var m as T.Rules.Marks
	m.push( T.Rules.Duration( 4 ) )
	return m.top( )
endfunction

function Longest( T as Type const ) as Int64
	return T.Rules.longest
endfunction

function Main( ) as Int32
	var v = Counter.Value( 5 )
	std.io.println( "{} {}", v, std.refl.typename( v ) )
	var c as Counter
	var h as Counter.History
	h.append( c.add( 2 ) )
	h.append( c.add( 2 ) )
	std.io.println( "{} {} {}", h[0], h[1], Counter.History( { 1, 2, 3 } ).size( ) )

	var t as Texts
	t.push( "a" )
	var e as Texts.Element
	e = "a"
	std.io.println( "{} {} {}", Stack.limit, t.copy( ).top( ), std.refl.typename( Texts.Element ) )
	std.io.println( "{} {} {}", std.refl.typename( Stack( of Int64 ).Element ), std.refl.typename( e ), std.refl.typename( Stack( of Texts.Element ).Same ) )
	var n as Stack( of Int64 )
	n.push( 5 )
	std.io.println( "{} {}", Last( n, 7 ), Zero( Stack( of Int64 ) ) )

	var a = Ruler.Where( ).x
	std.io.println( "{} {}", a, std.refl.typename( Ruler.Where.Axis ) )
	std.io.println( "{} {}", HasElement( Texts ), HasElement( Point ) )
	std.io.println( "{} {}", Mark( Clock ), std.refl.typename( Mark( Clock ) ) )

	var zeros = Stack( of Int64 ).Element[3]
	std.io.println( "{} {} {} {}", zeros[0], Stack( of Int64 ).Pair( )[1], Texts.Element( ).size( ), std.refl.typename( Stack( of Int64 ).Items ) )
	var small = 8 as Counter.Value
	std.io.println( "{} {}", small, Stack( of Int64 ).Element( 30 ) )
	var add = function( x as Counter.Value ) as Counter.Value x + 1
	std.io.println( "{} {}", add( 40 ), std.refl.typename( add( 1 ) ) )
	var made as Clock.Rules.Marks
	made.push( 6 )
	var pair as Stack( of Int32 ).Pair
	pair[1] = made.top( )
	std.io.println( "{} {}", made.top( ), pair[1] )
	std.io.println( "{}", Longest( Clock ) )
	return 0
endfunction
