' EXPECT: error more than the limit of 65536
function Main( args as String[] ) as Int32
	var big as UInt8[const 100_000]
	return 0
endfunction
