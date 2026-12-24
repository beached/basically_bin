' EXPECT: error A FINALLY can throw Int64, but it cannot throw, as it also runs while an error leaves.  Catch it inside
function Main( args as String[] ) as Int32
	try
		return 0
	finally
		throw 1
	endtry
endfunction
