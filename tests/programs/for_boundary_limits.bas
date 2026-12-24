' EXPECT: exit 0
function Main( ) as Int32
	var count = Int32( 0 )
	' The threshold bound - step lies outside the counter type.
	for i = Int8( -128 ) to -127 step 2
		count = count + 1
	next
	for i = Int8( 127 ) to 126 step -2
		count = count + 1
	next
	for i = UInt8( 0 ) to 1 step 255
		count = count + 1
	next
	if count <> 3 then
		return 1
	endif
	' The most negative step cannot be negated in the counter type.
	for i = Int8( 127 ) to -128 step -128
		count = count + 1
	next
	if count <> 5 then
		return 2
	endif
	' NEXT must stop even if the new bound is far behind the counter.
	var limit = Int8( 127 )
	for i = Int8( 126 ) to limit step 2
		limit = Int8( -128 )
		count = count + 1
	next
	if count <> 6 then
		return 3
	endif
	return 0
endfunction
