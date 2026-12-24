' EXPECT: error needs a callable
declare function apply_twice lib "basically_test_abi" ( f as cfunction( v as Int64 ) as Int64, value as Int64 ) as Int64

unsafe function Main( args as String[] ) as Int32
	return apply_twice( 5, 1 ) as Int32
endfunction
