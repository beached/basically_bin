' EXPECT: error Every row of a Int64[,] needs the same number of elements, not 2 and 1
' Rows of a literal have one size
function Main( args as String[] ) as Int32
	var m = { { 1, 2 }, { 3 } } as Int64[,]
	return 0
endfunction
