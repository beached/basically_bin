' EXPECT: error The CONST parameter n needs a type, and cannot be MUTABLE or a pack
function F( n const ) as Int64
	return 1
endfunction

function Main( args as String[] ) as Int32
	return 0
endfunction
