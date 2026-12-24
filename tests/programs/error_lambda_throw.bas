' EXPECT: error A lambda that captures variables cannot be thrown
function Main( args as String[] ) as Int32
	var n = 1
	try
		throw function( ) n
	catch
	endtry
	return 0
endfunction
