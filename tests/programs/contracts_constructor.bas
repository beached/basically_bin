' EXPECT: exit 0
' FLAGS: -fno-inline
import std.bitset

function InBounds( index as Int64, limit as Int64 ) as Boolean
	return index >= 0 and index < limit
endfunction

class FixedBuffer
	private var items as Int32[]

	function FixedBuffer( n as Int64 )
		Pre( n >= 0, "negative size" )
		Post( size( ) = n )
		items = Int32[n]
	endfunction

	function size( ) as Int64
		return items.size( )
	endfunction

	operator []( index as Int64 ) as Int32
		Pre( InBounds( index, size( ) ), "fixed index {} out of range for size {}", index, size( ) )
		return items[index]
	endoperator

	operator []=( index as Int64, value as Int32 )
		Pre( InBounds( index, size( ) ), "fixed index {} out of range for size {}", index, size( ) )
		items[index] = value
	endoperator
endclass

function SumBuffer( n as Int64 ) as Int32
	Pre( n >= 0 )
	var b = FixedBuffer( n )
	for i = 0 to n
		b[i] = ( i + 1 ) as Int32
	next
	var copy = b
	var total = Int32( 0 )
	for i = 0 to n
		total = total + copy[i]
	next
	return total
endfunction

function CountBits( mask as UInt32 ) as Int64
	var bs = std.Bitset( of UInt32 )( mask )
	var hits = 0
	for i = 0 to bs.size( )
		if bs[i] then
			hits = hits + 1
		endif
	next
	return hits
endfunction

function AlwaysSome( x as Int32 ) as Int32
	var opt = std.some( x )
	return opt.value( )
endfunction

function Main( ) as Int32
	if SumBuffer( 4 ) <> 10 then
		return 1
	endif
	if CountBits( &B10110 as UInt32 ) <> 3 then
		return 2
	endif
	if AlwaysSome( 42 ) <> 42 then
		return 3
	endif
	if std.math.gcd( 12, 8 ) <> 4 or std.math.lcm( 12, 8 ) <> 24 or Int64( 2 ).pow( 5 ) <> 32 then
		return 4
	endif
	return 0
endfunction
