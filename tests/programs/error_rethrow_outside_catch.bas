' EXPECT: error THROW without a value is only allowed inside a CATCH
function Main( args as String[] ) as Int32
	throw
	return 0
endfunction
