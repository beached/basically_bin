' EXPECT: error captures variables, so it cannot be a C function pointer
' Only a callable that holds nothing can be a C function pointer
declare function apply_twice lib "basically_test_abi" ( f as cfunction( v as Int64 ) as Int64, value as Int64 ) as Int64

unsafe function Main( args as String[] ) as Int32
	var k = 3
	return apply_twice( function( v ) v * k, 1 ) as Int32
endfunction
