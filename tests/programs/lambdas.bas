' EXPECT: exit 0
' OUTPUT: 42
' OUTPUT: 42
' OUTPUT: 10
' OUTPUT: 3 1
' OUTPUT: true
' OUTPUT: false true
' OUTPUT: a!
' OUTPUT: b!
' OUTPUT: 12
' OUTPUT: 10 12
' OUTPUT: 10
' OUTPUT: 1?a?2.5?
' OUTPUT: 3 2
' OUTPUT: 11
' OUTPUT: 21
' OUTPUT: a/a ab
' OUTPUT: 2 3
' OUTPUT: 2
' OUTPUT: 40 45 46
' OUTPUT: 45
' Lambdas refer to the variables they capture while the function that made
' them runs.  A copy, and so any lambda that leaves the function, has its own
function Each( values, f )
	foreach v in values
		f( v )
	next
endfunction

function Apply( f, value )
	return f( value )
endfunction

function MakeCounter( )
	var count = 0
	return function( ) as Int64
		count = count + 1
		return count
	endfunction
endfunction

' The lambda takes a copy of words with it
function Sizer( words as String[] )
	return function( ) words.size( )
endfunction

class Tally
	var sum = 0
	var scale = 2

	function AddAll( values as Int64[] )
		Each( values, function( v ) sum = sum + v * scale )
	endfunction

	' Its copy of scale can only be read
	function Scaler( )
		return function( v ) v * scale
	endfunction

	function Total( ) as Int64
		var f = function( ) self.sum
		return f( )
	endfunction

	' A member function's name calls it on self, which the lambda captures
	function Add( value as Int64 )
		sum = sum + value
	endfunction

	function AddEach( values as Int64[] )
		Each( values, function( v ) Add( v ) )
	endfunction

	function NextTotal( ) as Int64
		var outer = function( )
			var inner = function( ) Total( ) + 1
			return inner( )
		endfunction
		return outer( )
	endfunction

	function TotalReader( )
		return function( ) Total( )
	endfunction
endclass

' The lambda changes p, so the function has its own copy of it
function AppendNine( p as Int64[] ) as Int64
	var add = function( ) p.append( 9 )
	add( )
	return p.size( )
endfunction

' text is a copy, as the lambda changes the variable it was given
function Use( text as String, f ) as String
	var before = text
	f( )
	return before + "/" + text
endfunction

function Main( ) as Int32
	var double = function( x ) x * 2
	std.io.println( double( 21 ) as String )
	std.io.println( Apply( function( x as Int64 ) x + 1, 41 ) as String )
	var total = 0
	Each( { 1, 2, 3, 4 }, function( v ) total = total + v )
	std.io.println( total as String )
	var c1 = MakeCounter( )
	var c2 = MakeCounter( )
	_ = c1( )
	_ = c1( )
	std.io.println( "{} {}", c1( ), c2( ) )
	' A lambda sees later changes; a copy has its own variables
	var limit = 3
	var below = function( v ) v < limit
	limit = 10
	std.io.println( below( 5 ) as String )
	var copy = below
	limit = 1
	std.io.println( "{} {}", below( 5 ), copy( 5 ) )
	Each( { "a", "b" }, function( name ) std.io.println( "{}!", name ) )
	var t = Tally( )
	t.AddAll( { 1, 2, 3 } )
	std.io.println( t.sum as String )
	var sc = t.Scaler( )
	t.scale = 100
	std.io.println( "{} {}", sc( 5 ), t.Total( ) )
	' The inner lambda changes the outer function's variable
	var n = 0
	var outer = function( k )
		var inner = function( ) n = n + k
		inner( )
		inner( )
	endfunction
	outer( 5 )
	std.io.println( n as String )
	var show = function( x ) x as String + "?"
	std.io.println( show( 1 ) + show( "a" ) + show( 2.5 ) )
	var arr = { 1, 2 }
	std.io.println( "{} {}", AppendNine( arr ), arr.size( ) )
	foreach w in { 10, 20 }
		var g = function( ) w + 1
		std.io.println( g( ) as String )
	next
	var s = "a"
	std.io.println( "{} {}", Use( s, function( ) s = s + "b" ), s )
	var words = { "x", "y" }
	var size = Sizer( words )
	words.append( "z" )
	std.io.println( "{} {}", size( ), words.size( ) )
	var m = 1
	var f = function( ) m = m + 1
	var h = f
	h( )
	h( )
	f( )
	std.io.println( m as String )
	var t2 = Tally( )
	t2.AddEach( { 10, 30 } )
	var reader = t2.TotalReader( )
	t2.AddEach( { 5 } )
	std.io.println( "{} {} {}", reader( ), t2.sum, t2.NextTotal( ) )
	t2.sum = 0
	std.io.println( ( reader( ) + 5 ) as String )
	return 0
endfunction
