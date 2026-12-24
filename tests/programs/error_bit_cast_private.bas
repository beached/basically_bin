' EXPECT: error Counter.count is private
class Counter
	private var count = 0
endclass

function Main( args as String[] ) as Int32
	var c = std.bit_cast( Counter, 5 )
	return 0
endfunction
