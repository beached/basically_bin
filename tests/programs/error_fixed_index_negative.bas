' EXPECT: error out of range
' A negative constant index is known to be out of range when compiling
function Main( args as String[] ) as Int32
	var values as Int64[const 4]
	return values[-1] as Int32
endfunction
