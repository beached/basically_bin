' EXPECT: error A CATCH that catches anything must be the last
function Main( args as String[] ) as Int32
	try
		throw 1
	catch
	catch( e as Int64 )
	endtry
	return 0
endfunction
