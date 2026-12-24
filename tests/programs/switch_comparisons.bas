' EXPECT: exit 0
' CASE values that are not constants, floats, and a large range are compared
' in order
function Pick( n as Int64, limit as Int64 ) as Int32
	switch n
	case limit
		return 1
	case 0 to 100000
		return 2
	endswitch
	return 3
endfunction

function Band( x as Float64 ) as Int32
	switch x
	case 0.0 to 0.5
		return 1
	case 1.0
		return 2
	default
		return 3
	endswitch
endfunction

function Main( ) as Int32
	if Pick( 5, 5 ) <> 1 or Pick( 6, 5 ) <> 2 or Pick( -6, 5 ) <> 3 then
		return 1
	endif
	if Band( 0.25 ) <> 1 or Band( 1.0 ) <> 2 or Band( 0.75 ) <> 3 then
		return 2
	endif
	var total = Int32( 0 )
	for i = Int32( 0 ) to 4
		switch i
		case 2
			continue
		default
			total = total + i
		endswitch
	next
	if total <> 4 then
		return 3
	endif
	return 0
endfunction
