' EXPECT: exit 0
' Members, constructors, member functions, self, copies and parameters
class Point
	var x = Float64( )
	var y = 0.0
	private var moves = Int32( 0 )

	' A generic constructor
	function Point( a, b )
		self.x = a as Float64
		y = b as Float64
	endfunction

	function Point( )
	endfunction

	function Move( dx as Float64, dy as Float64 )
		x = x + dx
		self.y = self.y + dy
		moves = moves + 1
	endfunction

	function Moves( ) as Int32
		return moves
	endfunction

	function sum( ) as Float64
		return x + y
	endfunction

	' Calls another member function on self by name
	function Twice( ) as Float64
		return sum( ) * 2.0
	endfunction

	function Moved( dx as Float64 ) as Point
		var p = self
		p.Move( dx, 0.0 )
		return p
	endfunction
endclass

' No constructors: an implicit default one, and members of a class type
class Segment
	var start = Point( 1, 1 )
	var finish as Point
endclass

operator +( a as Point, b as Point ) as Point
	return Point( a.x + b.x, a.y + b.y )
endoperator

' Changes its copy only
function Shifted( p as Point ) as Float64
	p.Move( 10.0, 10.0 )
	return p.sum( )
endfunction

function Reset( p as Point mutable )
	p = Point( )
endfunction

function Main( ) as Int32
	var p = Point( 1, 2 )
	p.Move( 1.0, 1.0 )
	if p.x <> 2.0 or p.y <> 3.0 or p.Moves( ) <> 1 or p.Twice( ) <> 10.0 then
		return 1
	endif
	' Copies are independent
	var q = p
	q.x = 100.0
	if p.x <> 2.0 then
		return 2
	endif
	' A non-MUTABLE parameter is a copy
	if Shifted( p ) <> 25.0 or p.sum( ) <> 5.0 then
		return 3
	endif
	' A result built in the caller, and temporaries
	var r = p.Moved( 5.0 )
	if r.x <> 7.0 or p.x <> 2.0 or Point( 3, 4 ).sum( ) <> 7.0 then
		return 4
	endif
	var s = p + r
	if s.x <> 9.0 or s.y <> 6.0 then
		return 5
	endif
	var seg as Segment
	seg.finish.y = 4.0
	if seg.start.x <> 1.0 or seg.finish.x <> 0.0 or seg.finish.y <> 4.0 then
		return 6
	endif
	Reset( p )
	if p.x <> 0.0 or p.Moves( ) <> 0 then
		return 7
	endif
	' Assignment, including to itself
	q = s
	q = q
	if q.x <> 9.0 then
		return 8
	endif
	return 0
endfunction
