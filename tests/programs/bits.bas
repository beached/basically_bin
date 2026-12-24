' EXPECT: exit 252
' -16 >> 2 is an arithmetic shift, -4, which is exit code 252
function Main( ) as Int32
	var x = Int32( 1 ) << 4
	var y = ( x | 3 ) ^ 2
	if y <> 17 then
		return 1
	endif
	return -x >> 2
endfunction
