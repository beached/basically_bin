' EXPECT: exit 0
' Arrays of classes: elements are constructed, copied, moved and destroyed,
' each exactly once.  A Guard that is still armed when destroyed traps
class Guard
	var armed = false
	var id = Int64( 0 )

	function Guard( a as Boolean, n as Int64 )
		armed = a
		id = n
	endfunction

	function ~Guard( )
		if armed then
			precondition_violation( )
		endif
	endfunction

	function Disarm( )
		armed = false
	endfunction
endclass

class Point
	var x = Int64( 0 )
	var y = Int64( 0 )

	function Point( )
	endfunction

	function Point( a as Int64, b as Int64 )
		x = a
		y = b
	endfunction

	function Move( d as Int64 )
		x = x + d
	endfunction
endclass

function Main( ) as Int32
	var ps = Point[3]( 1, 2 )
	if ps.size( ) <> 3 or ps[2].x <> 1 or ps[2].y <> 2 then
		return 1
	endif
	ps[1].x = 5
	ps[0].Move( 10 )
	if ps[0].x <> 11 or ps[1].x <> 5 or ps[2].x <> 1 then
		return 2
	endif
	var p = Point( 3, 4 )
	var copies = Point[2]( p )
	var q = copies[1]
	q.x = 0
	if copies[1].x <> 3 or copies[0].y <> 4 then
		return 3
	endif
	var defaults = Point[2]
	defaults.resize( 4 )
	if defaults[3].x <> 0 then
		return 4
	endif
	var literal = {Point( 1, 1 ), p}
	if literal[1].y <> 4 then
		return 5
	endif

	' Every armed Guard is disarmed before the arrays die.  Copies of armed
	' guards are armed too, so each one must be disarmed or never made
	var guards = Guard[2]( false, 0 )
	guards.append( Guard( true, 1 ) )
	guards.insert( 0, Guard( true, 2 ) )
	guards[0].Disarm( )
	var popped = guards.pop( )
	popped.Disarm( )
	guards.remove( 0 )
	guards.fill( Guard( false, 3 ) )
	guards.reverse( )
	var more = guards.slice( 0, 1 )
	more.append_all( guards )
	more.remove( 1, more.size( ) - 1 )
	if more.size( ) <> 1 or more[0].id <> 3 or guards.size( ) <> 2 then
		return 6
	endif
	return 0
endfunction
