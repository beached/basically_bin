' EXPECT: exit 0
' OUTPUT: chunks=150
' OUTPUT: strings=s0,s1,s2,s3,s4,s5
' OUTPUT: cow=10,20,30,40
' OUTPUT: rows=200
' OUTPUT: subview=1,2,3,4,5,6
' OUTPUT: bad true
' OUTPUT: cancelled
' OUTPUT: rows_bad true
import std.task
import std.time

class Bad
	var n = 0

	function Bad( n as Int64 )
		self.n = n
	endfunction
endclass

function Main( ) as Int32
	' 1D parallel_for_chunks across many sizes and chunk sizes
	var right = 0
	for size = 0 to 150
		var values = Int64[size]
		var chunk_size = ( size % 7 ) + 1
		std.task.parallel_for_chunks( values, chunk_size, function( start, chunk )
			for i = 0 to chunk.size( )
				chunk[i] = ( start + i ) * ( start + i )
			next
		endfunction )
		var ok = true
		for i = 0 to size
			if values[i] <> i * i then
				ok = false
			endif
		next
		if ok then
			right = right + 1
		endif
	next
	std.io.println( "chunks={}", right )

	' Heap-allocated String[] elements written in parallel
	var words = { "a", "long heap string one", "b", "long heap string two", "c", "d" } as String[]
	std.task.parallel_for_chunks( words, 2, function( start, chunk )
		for i = 0 to chunk.size( )
			chunk[i] = std.format( "s{}", start + i )
		next
	endfunction )
	std.io.println( "strings={},{},{},{},{},{}", words[0], words[1], words[2], words[3], words[4], words[5] )

	' Copy-on-write safety: mutating a copy leaves the original untouched
	var orig = { 10, 20, 30, 40 } as Int64[]
	var copy = orig
	std.task.parallel_for_chunks( copy, 2, function( _, chunk )
		for i = 0 to chunk.size( )
			chunk[i] = chunk[i] + 100
		next
	endfunction )
	std.io.println( "cow={},{},{},{}", orig[0], orig[1], orig[2], orig[3] )

	' 2D parallel_for_rows (including empty 0x5 grid)
	var empty_grid = Int64[0, 5]
	std.task.parallel_for_rows( empty_grid, function( y, row )
		row[0] = y
	endfunction )

	var grid = Int64[20, 10]
	std.task.parallel_for_rows( grid, function( y, row )
		for x = 0 to row.size( )
			row[x] = y * 100 + x
		next
	endfunction )
	var grid_ok = 0
	for y = 0 to 20
		for x = 0 to 10
			if grid[y, x] = y * 100 + x then
				grid_ok = grid_ok + 1
			endif
		next
	next
	std.io.println( "rows={}", grid_ok )

	' Nested mutable_view inside chunk callback
	var flat = Int64[6]
	std.task.parallel_for_chunks( flat, 3, function( start, block )
		scope
			var left = block.mutable_view( 0, 2 )
			left[0] = start + 1
			left[1] = start + 2
		endscope
		block[2] = start + 3
	endfunction )
	std.io.println( "subview={},{},{},{},{},{}", flat[0], flat[1], flat[2], flat[3], flat[4], flat[5] )

	' First error cancels the rest
	var err_arr = Int64[100]
	try
		std.task.parallel_for_chunks( err_arr, 1, function( start, chunk, token )
			if start >= 70 then
				throw Bad( start )
			endif
			token.sleep( std.time.seconds( 60 ) )
			chunk[0] = start
		endfunction )
		std.io.println( "not reached" )
	catch( e as Bad )
		std.io.println( "bad {}", e.n >= 70 )
	endtry

	' Token cancellation
	var cancel_arr = Int64[10]
	var limit as std.task.Token
	try
		std.task.parallel_for_chunks( cancel_arr, 1, function( _, _, token )
			token.sleep( std.time.seconds( 60 ) )
		endfunction, limit.child( std.time.milliseconds( 5 ) ) )
	catch( _ as std.task.CancelledError )
		std.io.println( "cancelled" )
	endtry

	' Error handling in parallel_for_rows
	var err_grid = Int64[60, 4]
	try
		std.task.parallel_for_rows( err_grid, function( y, row, token )
			if y >= 40 then
				throw Bad( y )
			endif
			token.sleep( std.time.seconds( 60 ) )
			row[0] = y
		endfunction )
		std.io.println( "not reached" )
	catch( e as Bad )
		std.io.println( "rows_bad {}", e.n >= 40 )
	endtry

	return 0
endfunction
