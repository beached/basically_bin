' EXPECT: error It refers to r, which cannot be copied, and is not moved into it
class Res
	private var h as Handle
	var id = 0 as Int32

	function Res( )
	endfunction

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

class C
	var r as Res

	function Make( )
		return function( ) as Int32
			return r.id
		endfunction
	endfunction
endclass

function Main( args as String[] ) as Int32
	var c as C
	var m = c.Make( )
	return m( )
endfunction
