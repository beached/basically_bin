' EXPECT: error can throw, and an error cannot pass through C
declare function apply_twice lib "basically_test_abi" ( f as cfunction( v as Int64 ) as Int64, value as Int64 ) as Int64

function Check( v as Int64 ) as Int64
	if v > 10 then
		throw "too big"
	endif
	return v
endfunction

unsafe function Main( args as String[] ) as Int32
	return apply_twice( Check, 1 ) as Int32
endfunction
