' EXPECT: error a CASE range's first value is larger than its last
function Main( args as String[] ) as Int32
	var x = 0.5
	switch x
	case 1.0 to 0.0
		return 1
	endswitch
	return 0
endfunction
