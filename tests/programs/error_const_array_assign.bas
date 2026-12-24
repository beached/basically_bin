' EXPECT: error A CONST cannot be assigned to
const primes = { 2, 3, 5 }

function Main( args as String[] ) as Int32
	primes[0] = 1
	return 0
endfunction
