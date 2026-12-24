' EXPECT: error In FUNCTION Main: N of CLASS Fixed is worked out while compiling, so it cannot use n, which is a variable
class Fixed( of T, N as Int64 const )
	var items as T[const N]
endclass

function Main( args as String[] ) as Int32
	var n = 3
	var f as Fixed( of Int64, n )
	return 0
endfunction
