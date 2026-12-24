' EXPECT: error DECLARE FUNCTION calloc: FREE Release must name a LIB function that takes one Handle
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Int32[] length count free Release

function Release( n as Int64 )
endfunction

function Main( args as String[] ) as Int32
	return 0
endfunction
