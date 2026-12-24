' EXPECT: error Res[] cannot be copied
import std.task

' Elements that can only be moved are
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var r = { Res( ) }
	_ = std.task.parallel_map( r, function( i ) i.n )
	return r.size( ) as Int32
endfunction
