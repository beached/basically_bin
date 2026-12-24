' EXPECT: exit 5
' TO CONST evaluates the bound once, so changing limit in the loop does not
' change how many times it runs
function Main( ) as Int32
	var limit = Int32( 5 )
	var count = Int32( 0 )
	for i = Int32( 0 ) to const limit
		limit = limit + 1
		count = count + 1
	next
	return count
endfunction
