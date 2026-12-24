' EXPECT: exit 0
function Fill( first as Int64, limit as Int64 ) as Int32
	var a = Int64[10]
	std.optimization.will_write_promise( a, first, limit )
	for i = first to limit
		a[i] = i + 1
	next
	for i = 0 to a.size( )
		if first <= i and i < limit then
			if a[i] <> i + 1 then
				return 1
			endif
		elseif a[i] <> 0 then
			return 2
		endif
	next
	return 0
endfunction

function Main( args as String[] ) as Int32
	var empty = Int64[0]
	std.optimization.will_write_promise( empty, 0, 0 )
	var a = Int64[args.size( )]
	std.optimization.will_write_promise( a, 0, a.size( ) )
	for i = 0 to a.size( )
		a[i] = i
	next
	return Fill( 0, 10 ) + Fill( 2, 7 ) + Fill( 5, 5 ) + Fill( 0, 3 ) + Fill( 9, 10 )
endfunction
