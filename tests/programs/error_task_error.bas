' EXPECT: error function Bad can throw Shared, which cannot be given to the thread that waits for it
import std.task

class Shared
	private var h as Handle
	var n = 1

	unsafe function Shared( )
	endfunction

	unsafe function Shared( other as Shared )
	endfunction
endclass

function Bad( ) as Int64
	throw Shared( )
endfunction

function Main( args as String[] ) as Int32
	var t = std.task.run( Bad )
	return 0
endfunction
