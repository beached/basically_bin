' EXPECT: error Cannot make a View of a temporary value
function Make( ) as Int64[]
	return { 1, 2, 3 }
endfunction

function Main( ) as Int32
	var v = Make( ).view( )
	std.io.println( "{}", v.size( ) )
	return 0
endfunction
