' EXPECT: exit 0
' FLAGS: -fno-inline
class PushBuffer
	private var items as Int32[]

	function size( ) as Int64
		return items.size( )
	endfunction

	function push( value as Int32 )
		Post( size( ) = old( size( ) ) + 1 )
		items.append( value )
	endfunction

	operator []( index as Int64 ) as Int32
		Pre( index >= 0 and index < size( ), "pushbuf index {} out of range for size {}", index, size( ) )
		return items[index]
	endoperator
endclass

function Bump( x as Int64 mutable )
	Post( x = old( x ) + 1 )
	x = x + 1
endfunction

function DoubleByValue( x as Int64 ) as Int64
	Post( Result = old( x ) * 2 )
	x = x * 2
	return x
endfunction

function AppendTag( s as String mutable, suffix as String )
	Pre( suffix <> "" )
	Post( s <> old( s ) )
	s = s + suffix
endfunction

function PushAndRead( v as Int32 ) as Int32
	var b = PushBuffer( )
	b.push( v )
	return b[0]
endfunction

function ResizeAndRead( n as Int64 ) as Int64
	Pre( n >= 8 )
	var bytes as Byte[]
	bytes.resize( n )
	std.write_as( Int64( 12345 ), bytes, 0 )
	return std.read_as( Int64, bytes, 0 )
endfunction

function Main( ) as Int32
	if PushAndRead( 77 ) <> 77 then
		return 1
	endif
	var n = 5
	Bump( n )
	if n <> 6 then
		return 2
	endif
	if DoubleByValue( 9 ) <> 18 then
		return 3
	endif
	var s = "hello"
	AppendTag( s, "!" )
	if s <> "hello!" then
		return 4
	endif
	if ResizeAndRead( 16 ) <> 12345 then
		return 5
	endif
	return 0
endfunction
