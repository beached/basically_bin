' EXPECT: trap
' MESSAGE: ring index 5 out of range for size 3
class Ring
	var items as Int32[]

	function Ring( n as Int64 )
		items = Int32[n]
	endfunction

	operator []( index as Int64 ) as Int32
		Pre( index >= 0 and index < items.size( ), "ring index {} out of range for size {}", index, items.size( ) )
		return items[index]
	endoperator
endclass

function Main( args as String[] ) as Int32
	var r = Ring( 3 )
	return r[args.size( ) + 4]
endfunction
