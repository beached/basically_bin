' EXPECT: exit 10
function Main( ) as Int32
	var f = 2.5 * 4.0
	var g = Float32( 1.5 )
	if g < 2.0 and f = 10.0 then
		return f as Int32
	endif
	return 0
endfunction
