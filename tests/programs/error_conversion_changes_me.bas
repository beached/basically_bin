' EXPECT: error CLASS Counter: OPERATOR AS Int64 cannot change self
class Counter
	var n = Int64( 0 )

	operator as Int64
		n = n + 1
		return n
	endoperator
endclass

function Main( args as String[] ) as Int32
	var c as Counter
	return ( c as Int64 ) as Int32
endfunction
