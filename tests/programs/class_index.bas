' EXPECT: exit 0
' OPERATOR [] and OPERATOR []= in a CLASS: reading calls the get, assigning
' calls the set, and changing an element in place calls the get, changes the
' copy, then calls the set
class Point
	var x = Int64( 0 )
	var y = Int64( 0 )

	function Move( d as Int64 )
		x = x + d
	endfunction
endclass

class Points
	private var items as Point[]
	var sets = Int64( 0 )

	function size( ) as Int64
		return items.size( )
	endfunction

	function Add( p as Point )
		items.append( p )
	endfunction

	operator []( index as Int64 ) as Point
		return items[index]
	endoperator

	operator []=( index as Int64, value as Point )
		sets = sets + 1
		items[index] = value
	endoperator
endclass

' Two indices, and elements that are numbers
class Grid
	private var cells as Int64[]
	private var width = Int64( 0 )

	function Grid( w as Int64, h as Int64 )
		width = w
		cells.resize( w * h )
	endfunction

	operator []( row as Int64, column as Int64 ) as Int64
		return cells[row * width + column]
	endoperator

	operator []=( row as Int64, column as Int64, value as Int64 )
		cells[row * width + column] = value
	endoperator
endclass

class Lines
	var all as Points[]
endclass

function Increment( n as Int64 mutable )
	n = n + 1
endfunction

function Shift( p as Point mutable )
	p.Move( 100 )
endfunction

function Main( ) as Int32
	var ps as Points
	ps.Add( Point( ) )
	ps.Add( Point( ) )
	if ps[1].x <> 0 or ps.sets <> 0 then
		return 1
	endif
	ps[1].x = 5
	ps[0].Move( 3 )
	if ps[1].x <> 5 or ps[0].x <> 3 or ps.sets <> 2 then
		return 2
	endif
	var q as Point
	q.y = 7
	ps[0] = q
	Shift( ps[1] )
	if ps[0].y <> 7 or ps[0].x <> 0 or ps[1].x <> 105 or ps.sets <> 4 then
		return 3
	endif

	var g = Grid( 3, 2 )
	g[1, 2] = 6
	Increment( g[1, 2] )
	g[0, 0] = g[1, 2] * 2
	if g[1, 2] <> 7 or g[0, 0] <> 14 or g[0, 1] <> 0 then
		return 4
	endif

	' An element of an element: each is written back, innermost first
	var lines as Lines
	lines.all.append( ps )
	lines.all[0][1].Move( 1 )
	if lines.all[0][1].x <> 106 or ps[1].x <> 105 then
		return 5
	endif
	return 0
endfunction
