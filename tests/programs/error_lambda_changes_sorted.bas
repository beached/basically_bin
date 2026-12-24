' EXPECT: error The lambda at line 6 changes a while sort uses it
function Main( args as String[] ) as Int32
	var a as String[]
	a.append( "a text that is on the heap " + args.size( ) as String )
	a.append( "another text on the heap " + args.size( ) as String )
	a.sort( function( x, y )
		if a.size( ) < 5 then
		for i = 0 to 1000
			a.append( "x" )
		next
		endif
		return x < y
	endfunction )
	std.io.println( "{}", a.size( ) )
	return 0
endfunction
