' EXPECT: error An Any can only be thrown again with THROW, tested with IS, or be the value of a SWITCH whose CASEs are types
function Main( args as String[] ) as Int32
	try
		throw 1
	catch( e )
		var kept = e
	endtry
	return 0
endfunction
