' EXPECT: error A View or a lambda that captures one cannot be thrown
function Main( ) as Int32
	var a = { 1, 2, 3 } as Int64[]
	throw a.view( )
	return 0
endfunction
