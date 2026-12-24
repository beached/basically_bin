' EXPECT: error Int64 is in more than one CASE
function Main( args as String[] ) as Int32
	try
		throw 1
	catch( e )
		switch e
		case Int64
			return 1
		case String, Int64
			return 2
		endswitch
	endtry
	return 0
endfunction
