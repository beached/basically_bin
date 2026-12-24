' EXPECT: error std.refl.copyable( F ), which is FALSE
import std.task

' Each task has its own copy of work
class Res
	private var h as Handle
	var n = 0
endclass

function Main( args as String[] ) as Int32
	var r = Res( )
	std.task.parallel_map( { 1, 2 }, function( i ) r.n + i )
	return 0
endfunction
