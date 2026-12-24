' EXPECT: error DECLARE FUNCTION calloc: LENGTH number must name an integer parameter
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Int32[] length number

function Main( args as String[] ) as Int32
	return 0
endfunction
