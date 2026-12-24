' EXPECT: trap
' MESSAGE: negative size
class FixedBuffer
	private var items as Int32[]

	function FixedBuffer( n as Int64 )
		Pre( n >= 0, "negative size" )
		items = Int32[n]
	endfunction
endclass

function Main( args as String[] ) as Int32
	var b = FixedBuffer( args.size( ) - 5 )
	_ = b
	return 0
endfunction
