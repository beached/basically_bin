' EXPECT: error In FUNCTION Main: N of CLASS Fixed is a number, not the type Int32
class Fixed( of T, N as Int64 const )
	var items as T[const N]
endclass

function Main( args as String[] ) as Int32
	var f as Fixed( of Int64, Int32 )
	return 0
endfunction
