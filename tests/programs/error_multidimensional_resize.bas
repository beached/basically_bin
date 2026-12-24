' EXPECT: error resize( ) of a Float64[,] takes 2 counts, one for each dimension, not 1
' A count for each dimension
function Main( args as String[] ) as Int32
	var m = Float64[3, 4]
	m.resize( 3 )
	return 0
endfunction
