' EXPECT: error DECLARE FUNCTION calloc: an array result needs LENGTH and the parameter that has its number of elements
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Int32[]

function Main( args as String[] ) as Int32
	return 0
endfunction
