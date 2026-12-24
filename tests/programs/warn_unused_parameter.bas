' EXPECT: exit 0
' WARNING: The parameter extra is never used
function first( value as Int64, extra as Int64 ) as Int64
	return value
endfunction

function Main( )
	_ = first( 1, 2 )
endfunction
