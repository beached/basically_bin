' EXPECT: error cannot be copied, as it has r, which cannot be copied.  a is used again later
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
	var a = function( ) as Int32
		return r.id
	endfunction
	var k = Keep( a )
	return a( )
endfunction
