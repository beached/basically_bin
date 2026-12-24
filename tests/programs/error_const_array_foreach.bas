' EXPECT: error The elements of CONST primes cannot be changed
const primes = { 2, 3, 5 }

function Main( args as String[] ) as Int32
	foreach p in primes
		p = 0
	next
	return 0
endfunction
