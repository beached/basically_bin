' EXPECT: error FOREACH needs an array, or a CLASS with FUNCTION size( ) AS Int64 and OPERATOR []( index AS Int64 ), not a Int64
function Main( args as String[] ) as Int32
	var n = 3
	foreach x in n
	next
	return 0
endfunction
