' EXPECT: error CLASS R is used with more than 1000 different sets of numbers
class R( of N as Int64 const )
	var after as R( of N + 1 )[]
endclass

function Main( args as String[] ) as Int32
	var r as R( of 1 )
	return 0
endfunction
