' EXPECT: error it captures s: Shared has a copy constructor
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
	var s = Shared( )
	var t = std.task.run( function( token ) s.n )
	return 0
endfunction
