' EXPECT: error There is no conversion from Point to Int64.  Declare OPERATOR AS Int64 in CLASS Point
class Point
	var x = Int64( 0 )
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var n = p as Int64
	return 0
endfunction
