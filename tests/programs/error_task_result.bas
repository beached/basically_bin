' EXPECT: error needs std.task.__SendsResult( F ), which is FALSE
import std.task

class Shared
	private var h as Handle
	var n = 1

	unsafe function Shared( )
	endfunction

	unsafe function Shared( other as Shared )
	endfunction
endclass

function Main( args as String[] ) as Int32
	var t = std.task.run( function( ) as Shared
		return Shared( )
	endfunction )
	return 0
endfunction
