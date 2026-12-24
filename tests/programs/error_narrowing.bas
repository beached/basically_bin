' EXPECT: error Only widening conversions are implicit
function Main( args as String[] ) as Int32
	var big = Int64( 1 )
	return big
endfunction
