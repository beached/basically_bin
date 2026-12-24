' EXPECT: exit 0
' OUTPUT: took a
' OUTPUT: ~a
' OUTPUT: again
' OUTPUT: ~again
' OUTPUT: ~same
' OUTPUT: ~same
' OUTPUT: took case
' OUTPUT: ~case
' OUTPUT: ~case
' OUTPUT: ~start
' OUTPUT: ~b2
' OUTPUT: ~b0
' OUTPUT: ~b1
' OUTPUT: ~old
' OUTPUT: ~new
' OUTPUT: ~moved
' OUTPUT: ~kept
' OUTPUT: ~slot
' OUTPUT: ~first
' OUTPUT: ~put
' OUTPUT: ~zero
' More moves: each object is still destroyed exactly once.  x = x copies, and
' assigning destroys the old value first, so ~same is printed twice
class Tracked
	var name = ""

	function Tracked( n as String )
		name = n
	endfunction

	function ~Tracked( )
		std.io.println( "~{}", name )
	endfunction
endclass

function Take( t as Tracked )
	var kept = t
	std.io.println( "took {}", kept.name )
endfunction

' Holds one Tracked, set with []=, which keeps the value it is given
class Slot
	var item = Tracked( "slot" )

	operator []( _ as Int64 ) as Tracked
		return item
	endoperator

	operator []=( _ as Int64, value as Tracked )
		item = value
	endoperator
endclass

' Moved from, then given a new value and used again
function Reuse( )
	var a = Tracked( "a" )
	Take( a )
	a = Tracked( "again" )
	std.io.println( a.name )
endfunction

' x = x is not a move
function Same( )
	var x = Tracked( "same" )
	x = x
endfunction

function Switched( n as Int64 )
	var a = Tracked( "case" )
	switch n
	case 1
		Take( a )
	case 2
		std.io.println( a.name )
	endswitch
endfunction

' CONTINUE goes to the next time round, where b is given a new value first
function Continued( ) as Int64
	var list as Tracked[]
	var b = Tracked( "start" )
	for i = 0 to 3
		b = Tracked( "b" + i as String )
		if i = 2 then
			continue
		endif
		list.insert( 0, b )
	next
	return list.size( )
endfunction

' Moved into a variable that already holds an object
function Into( )
	var kept = Tracked( "kept" )
	_ = kept
	var x = Tracked( "old" )
	var y = Tracked( "moved" )
	x = y
	y = Tracked( "new" )
endfunction

function Set( )
	var slot as Slot
	var v = Tracked( "put" )
	slot[0] = v
	var first = Tracked( "first" )
	_ = first
endfunction

function Main( ) as Int32
	Reuse( )
	Same( )
	Switched( 1 )
	Switched( 3 )
	if Continued( ) <> 2 then
		return 1
	endif
	Into( )
	Set( )
	var zero = Tracked( "zero" )
	_ = zero
	return 0
endfunction
