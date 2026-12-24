' EXPECT: exit 0
' FLAGS: -fno-inline
function MatrixAt( grid as Int32[,], r as Int64, c as Int64 ) as Int32
	Pre( grid.rank( ) = 2 and not grid.is_empty( ) )
	Pre( r >= 0 and r < grid.size( 0 ), "row {} out of range for size {}", r, grid.size( 0 ) )
	Pre( c >= 0 and c < grid.size( 1 ), "col {} out of range for size {}", c, grid.size( 1 ) )
	return grid[r, c]
endfunction

function SumMatrix( grid as Int32[,] ) as Int32
	var total = Int32( 0 )
	for r = 0 to grid.size( 0 )
		for c = 0 to grid.size( 1 )
			total = total + MatrixAt( grid, r, c )
		next
	next
	return total
endfunction

function CountMatches( units as Char8[] ) as Int64
	var hits = 0
	for i = 0 to units.size( )
		if units.matches_at( i, "ab" ) then
			hits = hits + 1
		endif
	next
	return hits
endfunction

function ParseFirst( units as Char8[] ) as Int64
	var n = 0
	_ = std.numeric.from_chars( units, n )
	return n
endfunction

function Main( ) as Int32
	var m = Int32[2, 3]( 2 )
	var u = "ab12ab".code_units( )
	var s = SumMatrix( m )
	var h = CountMatches( u )
	var p = ParseFirst( "30".code_units( ) )
	if s <> 12 or h <> 2 or p <> 30 then
		return 1
	endif
	return 0
endfunction
