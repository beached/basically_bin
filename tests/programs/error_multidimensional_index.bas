' EXPECT: error A Float64[,] takes 2 indexes, one for each dimension
' One index is not a row
function Main( args as String[] ) as Int32
	var m = Float64[3, 4]
	m[1] = 1.0
	return 0
endfunction
