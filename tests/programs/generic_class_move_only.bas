' EXPECT: exit 0
' OUTPUT: own Res
' OUTPUT: false
' OUTPUT: own Int32
' OUTPUT: own Own( of Int32 )
' OUTPUT: gone Own( of Int32 )
' OUTPUT: gone Int32
' OUTPUT: gone Res
' OUTPUT: free 1
' A generic class of a type that can only be moved, and the order of destructors
class Res
	private var h as Handle
	var id = 0

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		std.io.println( "free {}", id )
	endfunction
endclass

class Own( of T )
	var items as T[]

	function Own( )
		Hello( )
	endfunction

	private function Hello( )
		std.io.println( "own {}", std.refl.typename( T ) )
	endfunction

	function ~Own( )
		std.io.println( "gone {}", std.refl.typename( T ) )
	endfunction

	function Copy( ) as T
		return items[0]
	endfunction
endclass

class Two
	var a as Own( of Int32 )
	var b as Own( of Own( of Int32 ) )
endclass

unsafe function Main( ) as Int32
	var o as Own( of Res )
	o.items.append( Res( 1 ) )
	std.io.println( std.refl.copyable( Own( of Res ) ) as String )
	var t as Two
	_ = t
	return 0
endfunction
