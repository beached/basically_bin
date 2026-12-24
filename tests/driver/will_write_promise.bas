' The external function writes all count elements, which LLVM cannot know.
declare function CountElements lib "producer" ( ) as Int64
declare function Produce lib "producer" ( values as Int64[] mutable, count as Int64 )

unsafe function Main( ) as Int32
	var n = CountElements( )
	var values = Int64[n]
	std.optimization.will_write_promise( values, 0, n )
	Produce( values, n )
	return 0
endfunction
