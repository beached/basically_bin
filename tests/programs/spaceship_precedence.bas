' EXPECT: exit 0
' <=> and cmp bind tighter than the comparisons, on either side
function Main( ) as Int32
	var a = Int32( 1 )
	var b = Int32( 2 )
	if b cmp a <> 1 then
		return 1
	endif
	if 1 <> b cmp a then
		return 2
	endif
	if not a <=> b < 0 then
		return 3
	endif
	if not 0 > a <=> b then
		return 4
	endif
	return 0
endfunction
