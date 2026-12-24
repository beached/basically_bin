' EXPECT: error which is FALSE for T = P
function Main( args as String[] ) as Int32
	var s = Sorted( of P )( )
	return 0
endfunction

class P
	var x = 1
endclass

class Sorted( of T ) where std.refl.valid( std.refl.value( T ) < std.refl.value( T ) )
	var items as T[]
endclass
