' Run in gdb by tests/debugger.cmake, which stops on these lines by number
class Point
	var x = 0
	var y = 0

	function Moved( dx as Int64 ) as Point
		var result = self
		result.x = result.x + dx
		return result
	endfunction
endclass

function Total( values as Int64[] ) as Int64
	var sum = 0
	foreach value in values
		sum = sum + value
	next
	return sum
endfunction

function Main( args as String[] ) as Int32
	var name = "point"
	var p as Point
	p.y = 7
	var q = p.Moved( 5 )
	var values = {1, 2, 3}
	var total = Total( values )
	std.io.println( "{} {} {}", name, q.x, total )
	return ( args.size( ) - 1 ) as Int32
endfunction
