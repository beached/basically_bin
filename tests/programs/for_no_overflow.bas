' EXPECT: exit 1
' 250 + 10 would wrap a UInt8.  The counter is never stepped past the bound
function Main( ) as Int32
	var count = Int32( 0 )
	for i = UInt8( 250 ) to 255 step 10
		count = count + 1
	next
	return count
endfunction
