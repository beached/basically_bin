' EXPECT: exit 26
' Visits 10, 8, 6, 4, 2, 0, skipping 4.  TO is exclusive, so -1 is not visited
function Main( ) as Int32
	var total = Int32( 0 )
	for i = Int32( 10 ) to -1 step -2
		if i = 4 then
			continue
		endif
		total = total + i
	next
	return total
endfunction
