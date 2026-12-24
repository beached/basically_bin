' EXPECT: exit 31
function Scale( value as Int32, factor as Int32 = 2, offset as Int32 = 1 ) as Int32
	return value * factor + offset
endfunction

function Main( ) as Int32
	' 5 * 2 + 1, 5 * 3 + 1, 1 * 4 + 6
	return Scale( 5 ) + Scale( 5, 3 ) + Scale( 1, 4, 6 ) - 6
endfunction
