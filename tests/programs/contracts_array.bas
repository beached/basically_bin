' EXPECT: exit 0
function Keep( xs as Int32[] ) as Int32[]
	Pre( xs.size( ) > 0 )
	Pre( xs[0] > 0 )
	Post( Result.size( ) = xs.size( ) )
	return xs
endfunction

function Change( xs as Int32[] ) as Int32
	Pre( xs.size( ) > 0 )
	Pre( xs[0] = 5 )
	Post( xs[0] = 6 )
	xs[0] = 6
	return xs[0]
endfunction

function Main( ) as Int32
	var a = Int32[1]
	a[0] = 5
	var r = Change( a )
	if r <> 6 or a[0] <> 5 then
		return 1
	endif
	var b = Keep( a )
	return b[0] - 5
endfunction
