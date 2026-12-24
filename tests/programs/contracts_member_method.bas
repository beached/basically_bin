' EXPECT: exit 0
' FLAGS: -fno-inline
class Buffer
	private var items as Int32[]

	function resize( requested_size as Int64 )
		Pre( requested_size >= 0 )
		Post( size( ) = requested_size )
		items.resize( requested_size )
	endfunction

	' Declared after resize to verify forward references work in contracts
	function size( ) as Int64
		return items.size( )
	endfunction

	function is_empty( ) as Boolean
		return size( ) = 0
	endfunction

	operator []( index as Int64 ) as Int32
		Pre( index >= 0 and index < size( ), "buffer index {} out of range for size {}", index, size( ) )
		return items[index]
	endoperator

	operator []=( index as Int64, value as Int32 )
		Pre( index >= 0 and index < size( ), "buffer index {} out of range for size {}", index, size( ) )
		items[index] = value
	endoperator
endclass

function Unwrap( opt as Optional( of Int32 ) ) as Int32
	Pre( opt.has_value( ) )
	return opt.value( )
endfunction

function FillAndSum( n as Int64 ) as Int32
	Pre( n >= 0 )
	var b = Buffer( )
	b.resize( n )
	for i = 0 to n
		b[i] = ( i + 1 ) as Int32
	next
	var total = Int32( 0 )
	for i = 0 to n
		total = total + b[i]
	next
	return total
endfunction

function Main( ) as Int32
	var b = Buffer( )
	if not b.is_empty( ) then
		return 1
	endif
	if FillAndSum( 4 ) <> 10 then
		return 2
	endif
	var opt = std.some( Int32( 7 ) )
	if Unwrap( opt ) <> 7 then
		return 3
	endif
	return 0
endfunction
