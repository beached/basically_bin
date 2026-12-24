' EXPECT: error It refers to r, which cannot be copied, and is not moved into it
class Res
	private var h as Handle
	var id = 0 as Int32

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

function Keep( f )
	return function( )
		return f( )
	endfunction
endfunction

function Main( args as String[] ) as Int32
	var r = Res( 1 )
	var k = Keep( function( ) as Int32
		return r.id
	endfunction )
	return r.id
endfunction
