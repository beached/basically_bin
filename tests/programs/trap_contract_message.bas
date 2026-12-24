' EXPECT: trap
' MESSAGE: index 5 out of range for size 3
function At( xs as Int32[], index as Int64 ) as Int32
	Pre( index >= 0 and index < xs.size( ), "index {} out of range for size {}", index, xs.size( ) )
	return xs[index]
endfunction

function Main( args as String[] ) as Int32
	var xs = Int32[3]
	return At( xs, args.size( ) + 4 )
endfunction
