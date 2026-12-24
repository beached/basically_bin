' EXPECT: trap
' MESSAGE: buffer index 4 out of range for size 2
class Buffer
	private var items as Int32[]

	function size( ) as Int64
		return items.size( )
	endfunction

	function resize( requested_size as Int64 )
		Pre( requested_size >= 0 )
		Post( size( ) = requested_size )
		items.resize( requested_size )
	endfunction

	operator []( index as Int64 ) as Int32
		Pre( index >= 0 and index < size( ), "buffer index {} out of range for size {}", index, size( ) )
		return items[index]
	endoperator
endclass

function Main( args as String[] ) as Int32
	var b = Buffer( )
	b.resize( 2 )
	return b[args.size( ) + 3]
endfunction
