' EXPECT: error CLASS Point has more than one OPERATOR AS Int64
class Point
	var x = Int64( 0 )

	operator as Int64
		return x
	endoperator

	operator as Int64
		return 0
	endoperator
endclass

function Main( args as String[] ) as Int32
	return 0
endfunction
