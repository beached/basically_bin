' EXPECT: error CONST x cannot be worked out while compiling: it did not finish within 1 second, the limit --const-eval-limit sets
' FLAGS: --const-eval-limit=1
function Forever( ) as Int64
	loop
	endloop
	return 1
endfunction

const x = Forever( )

function Main( args as String[] ) as Int32
	return 0
endfunction
