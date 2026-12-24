' EXPECT: error In FUNCTION Main: CLASS Fixed takes a type there, not a number
class Fixed( of T, N as Int64 const )
	var items as T[const N]
endclass

function Main( args as String[] ) as Int32
	var f as Fixed( of 3, 4 )
	return 0
endfunction
