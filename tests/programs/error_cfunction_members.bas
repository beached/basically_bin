' EXPECT: error has member variables, so it cannot be a C function pointer
declare function apply_twice lib "basically_test_abi" ( f as cfunction( v as Int64 ) as Int64, value as Int64 ) as Int64

class Scale
	var by = 2

	operator ()( v as Int64 ) as Int64
		return v * by
	endoperator
endclass

unsafe function Main( args as String[] ) as Int32
	return apply_twice( Scale( ), 1 ) as Int32
endfunction
