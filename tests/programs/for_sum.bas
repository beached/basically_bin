' EXPECT: exit 45
function Main( ) as Int32
	var total = Int32( 0 )
	for i = 0 to 10
		total = total + i as Int32
	next
	return total
endfunction
