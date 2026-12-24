' EXPECT: exit 0
' OUTPUT: ~one
' OUTPUT: two
' OUTPUT: ~two-b
' OUTPUT: ~two
' OUTPUT: took three
' OUTPUT: ~three
' OUTPUT: end
' OUTPUT: end
' OUTPUT: ~three
' OUTPUT: ~start
' OUTPUT: ~four2
' OUTPUT: ~four1
' OUTPUT: ~four0
' OUTPUT: ~five
' OUTPUT: ~five
' OUTPUT: ~five
' OUTPUT: made
' OUTPUT: took seven
' OUTPUT: ~seven
' OUTPUT: took eight
' OUTPUT: ~eight
' OUTPUT: took nine
' OUTPUT: ~nine
' OUTPUT: took nine
' OUTPUT: ~nine
' OUTPUT: ~nine
' OUTPUT: ~ten
' OUTPUT: ~six!
' A copy of a variable that is not used again is a move: the variable is not
' destroyed.  Each object here is destroyed exactly once
class Tracked
	var name = ""

	function Tracked( n as String )
		name = n
	endfunction

	function ~Tracked( )
		std.io.println( "~{}", name )
	endfunction
endclass

' Owns t, as it moves it on
function Take( t as Tracked )
	var kept = t
	std.io.println( "took {}", kept.name )
endfunction

function Pair( x as Tracked, y as Tracked )
	var first = x
	_ = first
	var second = y
	_ = second
endfunction

' Not used again: b takes over a's object
function One( )
	var a = Tracked( "one" )
	var b = a
	_ = b
endfunction

' Used again: a copy
function Two( )
	var a = Tracked( "two" )
	var b = a
	b.name = "two-b"
	std.io.println( a.name )
endfunction

' Moved on one path only
function Three( give as Boolean )
	var a = Tracked( "three" )
	if give then
		Take( a )
	endif
	std.io.println( "end" )
endfunction

' Given a new value each time round before it is used again
function Four( ) as Int64
	var list as Tracked[]
	var t = Tracked( "start" )
	for i = 0 to 3
		t = Tracked( "four" + i as String )
		list.append( t )
	next
	return list.size( )
endfunction

' Twice in one call: copies
function Five( )
	var a = Tracked( "five" )
	Pair( a, a )
endfunction

' Built where the caller wants it
function Six( ) as Tracked
	var t = Tracked( "six" )
	t.name = t.name + "!"
	std.io.println( "made" )
	return t
endfunction

' Left by BREAK straight after: a move
function Eight( )
	var a = Tracked( "eight" )
	loop
		Take( a )
		break
	endloop
endfunction

' The next time round uses it again: copies
function Nine( )
	var a = Tracked( "nine" )
	for i = 0 to 2
		Take( a )
	next
endfunction

function Ten( )
	var x = Tracked( "ten" )
	var all = { x }
	_ = all
endfunction

function Main( ) as Int32
	One( )
	Two( )
	Three( true )
	Three( false )
	if Four( ) <> 3 then
		return 1
	endif
	Five( )
	var six = Six( )
	_ = six
	Take( Tracked( "seven" ) )
	Eight( )
	Nine( )
	Ten( )
	return 0
endfunction
