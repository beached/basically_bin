' EXPECT: error CONST x cannot be worked out while compiling: it reached a precondition violation (index.range) in Pick at line 5
' A precondition violation while compiling is a compile error
function Pick( n as Int64 ) as Int64
	var values = { 1, 2 }
	return values[n]
endfunction

function Main( args as String[] ) as Int32
	const x = Pick( 5 )
	return 0
endfunction
