' EXPECT: trap
' A null Handle cannot have elements
unsafe function Main( ) as Int32
	var empty as Handle
	var units as Char8[]
	copy_from_handle( empty, 3, units )
	return 0
endfunction
