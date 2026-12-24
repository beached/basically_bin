' EXPECT: error An index needs Int64 but has UInt32
function Main( args as String[] ) as Int32
	var a = {1, 2, 3}
	var i = UInt32( 1 )
	return a[i] as Int32
endfunction
