' EXPECT: trap
' MESSAGE: will_write_promise requires
function Main( ) as Int32
	var first = 0
	var a = Int64[3]
	std.optimization.will_write_promise( a, first, 4 )
	return 0
endfunction
