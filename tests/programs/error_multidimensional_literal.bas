' EXPECT: error A literal of a Int64[,] needs 2 levels of braces
' A level of braces for each dimension
function Main( args as String[] ) as Int32
	var m = { 1, 2 } as Int64[,]
	return 0
endfunction
