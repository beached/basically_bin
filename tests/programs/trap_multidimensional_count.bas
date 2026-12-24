' EXPECT: trap
' Too many elements to count
function Main( ) as Int32
	var n = 4294967296
	var m = Int8[n, n]
	return m.size( 0 ) as Int32
endfunction
