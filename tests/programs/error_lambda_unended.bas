' EXPECT: error This block is not ended: the file ends before its endfunction
function Main( args as String[] ) as Int32
	var f = function( x as Int64 )
		return x
	return 0
endfunction
