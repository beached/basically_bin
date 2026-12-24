' EXPECT: error CONST x cannot be worked out while compiling: it throws an error that nothing catches
function Fails( ) as Int64
	throw 5
endfunction

const x = Fails( )

function Main( args as String[] ) as Int32
	return 0
endfunction
