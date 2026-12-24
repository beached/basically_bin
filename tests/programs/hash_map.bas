' EXPECT: exit 0
' OUTPUT: 2 42 false
' OUTPUT: 27 nothing 0
' OUTPUT: false true
' OUTPUT: 10 false
' OUTPUT: 12 3 2 1
' OUTPUT: true nothing
' OUTPUT: 1 2 2
' OUTPUT: 1
' OUTPUT: {number: a number} false
' OUTPUT: x false
' OUTPUT: 10 value 144 value 64
' OUTPUT: true 8
' OUTPUT: true false
' OUTPUT: 5 6
' OUTPUT: 1052
' OUTPUT: {Ann, Bob, Cy} {10, 27, 42}
' OUTPUT: true
' OUTPUT: false true
' OUTPUT: {} true false
' OUTPUT: {1: 2}
' OUTPUT: true false
' OUTPUT: 2 5 true false
' OUTPUT: true
' OUTPUT: {3} false
' OUTPUT: true {yes}
' OUTPUT: zero none
' OUTPUT: free 1
' OUTPUT: took 20, 1 left
' OUTPUT: a 3
' OUTPUT: moved 1
' OUTPUT: free 3
' OUTPUT: free 20
' OUTPUT: true true true
import std.hash_map

' std.HashMap( of K, V ), std.HashSet( of T ) and std.hash
enum Kind as UInt8
	name = 3
	number
endenum

class Point
	var x as Int64
	var y as Int64

	function Point( )
	endfunction

	function Point( x as Int64, y as Int64 )
		self.x = x
		self.y = y
	endfunction

	function hash( ) as UInt64
		return std.hash( x, y )
	endfunction
endclass

' It cannot be made without a value
class Tag
	var text as String

	function Tag( text as String )
		self.text = text
	endfunction

	function hash( ) as UInt64
		return std.hash( text )
	endfunction
endclass

operator =( lhs as Point, rhs as Point ) precedence 10 as Boolean
	return lhs.x = rhs.x and lhs.y = rhs.y
endoperator

operator =( lhs as Tag, rhs as Tag ) precedence 10 as Boolean
	return lhs.text = rhs.text
endoperator

' It can only be moved
class Res
	private var h as Handle
	var id = 0

	unsafe function Res( id as Int64 )
		self.id = id
	endfunction

	function ~Res( )
		if id <> 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

class Holder
	private var ids as std.HashMap( of Int64, String )

	function add( id as Int64, text as String )
		ids[id] = text
	endfunction

	function text( id as Int64 ) as String
		return ids.value_or( id, "none" )
	endfunction
endclass

function Rand( seed as UInt64 mutable ) as Int64
	seed = seed.mul_wrapped( 6364136223846793005 ).add_wrapped( 1442695040888963407 )
	return ( seed >> 40 ) as Int64
endfunction

' Every change is also made to an array
function CompareWithArray( range as Int64, steps as Int64 ) as Boolean
	var map as std.HashMap( of Int64, Int64 )
	var model = Int64[range]
	var size = 0
	var seed = 7 as UInt64
	model.fill( -1 )
	for step_number = 0 to steps
		var key = Rand( seed ) % range
		var action = Rand( seed ) % 5
		' Mostly adds, then mostly removes
		if step_number / ( steps / 4 ) % 2 = 1 and action < 2 then
			action = 3
		endif
		if action < 2 then
			if model[key] < 0 then
				size = size + 1
			endif
			model[key] = step_number
			map[key - 50] = step_number
		elseif action = 2 then
			if map.insert( key - 50, step_number ) <> ( model[key] < 0 ) then
				return false
			endif
			if model[key] < 0 then
				model[key] = step_number
				size = size + 1
			endif
		elseif action = 3 then
			if map.remove( key - 50 ) <> ( model[key] >= 0 ) then
				return false
			endif
			if model[key] >= 0 then
				model[key] = -1
				size = size - 1
			endif
		elseif map.value_or( key - 50, -1 ) <> model[key] then
			return false
		endif
		if map.size( ) <> size then
			return false
		endif
	next
	var seen = 0
	foreach entry in map
		if model[entry.key + 50] <> entry.value then
			return false
		endif
		seen = seen + 1
	next
	return seen = size
endfunction

unsafe function Moved( )
	var map as std.HashMap( of String, Res )
	map["a"] = Res( 1 )
	map["b"] = Res( 2 )
	map["a"] = Res( 3 )
	_ = map.update( "b", function( r as Res mutable ) r.id = 20 )
	var taken = map.take( "b" )
	std.io.println( "took {}, {} left", taken.id, map.size( ) )
	map.each( function( key, r ) std.io.println( "{} {}", key, r.id ) )
	var other = map
	std.io.println( "moved {}", other.size( ) )
endfunction

function Main( ) as Int32
	var ages as std.HashMap( of String, Int64 )
	ages["Ann"] = 41
	ages["Bob"] = 27
	ages["Ann"] = 42
	std.io.println( "{} {} {}", ages.size( ), ages["Ann"], ages.contains( "Cy" ) )
	std.io.println( "{} {} {}", ages.find( "Bob" ), ages.find( "Cy" ), ages.value_or( "Cy", 0 ) )
	std.io.println( "{} {}", ages.insert( "Bob", 1 ), ages.insert( "Cy", 9 ) )
	ages["Cy"] = ages["Cy"] + 1
	std.io.println( "{} {}", ages["Cy"], ages.update( "Dee", function( n as Int64 mutable ) n = 0 ) )

	' Found by units, which are part of a longer text
	var counts as std.HashMap( of String, Int64 )
	var text = "the cat and the dog and the bird that is very much longer than most".code_units( )
	var start = 0
	while start < text.size( )
		var stop = text.find( " ", start ).value_or( text.size( ) )
		counts.update_or_insert( text.slice( start, stop - start ), 0, function( n as Int64 mutable ) n = n + 1 )
		start = stop + 1
	wend
	std.io.println( "{} {} {} {}", counts.size( ), counts["the"], counts["and"], counts["dog"] )
	std.io.println( "{} {}", counts.contains( text.slice( 0, 3 ) ), counts.find( text.slice( 1, 3 ) ) )

	' Text that is equal but not written the same way
	var accents as std.HashMap( of String, Int64 )
	accents["e\u0301"] = 1
	accents["\u212A"] = 2
	std.io.println( "{} {} {}", accents["é"], accents["K"], accents.find( "K".code_units( ) ) )
	std.io.println( accents.find( "é".code_units( ) ) )

	' Kinds of keys
	var kinds as std.HashMap( of Kind, String )
	kinds[Kind.number] = "a number"
	std.io.println( "{} {}", kinds, kinds.contains( Kind.name ) )
	var points as std.HashMap( of Point, String )
	points[Point( 1, 2 )] = "x"
	std.io.println( "{} {}", points[Point( 1, 2 )], points.contains( Point( 2, 1 ) ) )
	var tags as std.HashMap( of Tag, Tag )
	for i = 0 to 40
		tags[Tag( i as String )] = Tag( "value " + ( i * i ) as String )
	next
	for i = 0 to 40
		if i % 4 <> 0 then
			_ = tags.remove( Tag( i as String ) )
		endif
	next
	std.io.println( "{} {} {}", tags.size( ), tags[Tag( "12" )].text, tags.take( Tag( "8" ) ).text )
	var copy = tags
	_ = copy.remove( Tag( "12" ) )
	std.io.println( "{} {}", tags.contains( Tag( "12" ) ), copy.size( ) )
	var a = Int32[2]
	var b = a
	b[0] = 1
	std.io.println( "{} {}", std.hash( a ) = std.hash( a ), std.hash( a ) = std.hash( b ) )
	var wide as std.HashMap( of Int128, Int64 )
	wide[-1] = 5
	wide[1] = 6
	std.io.println( "{} {}", wide[-1], wide[1] )

	' foreach, with a break and continue
	var total = 0
	foreach entry in ages
		if entry.key = "Bob" then
			continue
		endif
		total = total + entry.value
	next
	foreach _ in ages
		total = total + 1000
		break
	next
	std.io.println( total )
	var names = ages.keys( )
	names.sort( )
	var numbers = ages.values( )
	numbers.sort( )
	std.io.println( "{} {}", names, numbers )

	' Equality does not depend on the order things were added in
	var up as std.HashMap( of Int64, Int64 )
	var down as std.HashMap( of Int64, Int64 )
	down.reserve( 1000 )
	for i = 0 to 100
		up[i] = i
		down[99 - i] = 99 - i
	next
	std.io.println( up = down )
	down[5] = 6
	std.io.println( "{} {}", up = down, up <> down )
	up.clear( )
	std.io.println( "{} {} {}", up, up.is_empty( ), up.contains( 5 ) )
	up[1] = 2
	std.io.println( up )

	var primes as std.HashSet( of Int64 )
	std.io.println( "{} {}", primes.insert( 2 ), primes.insert( 2 ) )
	_ = primes.insert( 3 )
	total = 0
	foreach p in primes
		total = total + p
	next
	std.io.println( "{} {} {} {}", primes.size( ), total, primes.contains( 3 ), primes.remove( 4 ) )
	var same = primes
	std.io.println( same = primes )
	_ = same.remove( 2 )
	std.io.println( "{} {}", same, same = primes )
	var words as std.HashSet( of String )
	_ = words.insert( "yes" )
	std.io.println( "{} {}", words.contains( "yes".code_units( ) ), words.values( ) )

	var holder as Holder
	holder.add( 0, "zero" )
	std.io.println( "{} {}", holder.text( 0 ), holder.text( 1 ) )
	Moved( )
	std.io.println( "{} {} {}", CompareWithArray( 10, 4000 ), CompareWithArray( 300, 20000 ), CompareWithArray( 5000, 40000 ) )
	return 0
endfunction
