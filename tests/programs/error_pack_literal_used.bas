' EXPECT: error Argument 1 of Show needs Int32 but has Int64
' A FOREACH over the pack makes its arguments values, with their own types, so
' a literal 1 is an Int64 when it is passed on
function Show( value as Int32 ) as String
	return value as String
endfunction

function Both( ...args ) as String
	var text = ""
	foreach value in args
		text = text + value as String
	next
	return text + Show( ...args )
endfunction

function Main( args as String[] ) as Int32
	std.io.println( Both( 1 ) )
	return 0
endfunction
