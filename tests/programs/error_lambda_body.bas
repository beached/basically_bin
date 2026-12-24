' EXPECT: error In the lambda at line 3: No OPERATOR matches the arguments of +
function Main( args as String[] ) as Int32
	var f = function( x as Int64 ) x + "a"
	return 0
endfunction
