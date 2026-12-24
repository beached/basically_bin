' EXPECT: error There are two CATCH blocks for Int64
function Main( args as String[] ) as Int32
	try
		throw 1
	catch( a as Int64 )
	catch( b as Int64 )
	endtry
	return 0
endfunction
