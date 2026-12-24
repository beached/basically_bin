' EXPECT: trap
function Main( ) as Int32
	var a = { 1, 2 } as Int64[]
	std.io.println( "{}", a.slice( 3 ).size( ) )
	return 0
endfunction
