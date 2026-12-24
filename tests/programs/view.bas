' EXPECT: exit 0
' OUTPUT: 3 6 true
' OUTPUT: 60 20 3
' OUTPUT: 1 99 2
' OUTPUT: 99 5
' OUTPUT: hel 3
' OUTPUT: 7 8 9 4
' OUTPUT: 7 7 8 9
' OUTPUT: 258 1.5
' OUTPUT: 2 a text that is long enough to be on the heap
' OUTPUT: 0 4
' OUTPUT: x 53
' OUTPUT: x 55
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )

function Total( values as Int64[] ) as Int64
	var total = 0
	foreach v in values
		total = total + v
	next
	return total
endfunction

' It keeps what it is given, which is then a copy
function Kept( values as Int64[] ) as Int64[]
	return values
endfunction

' extra can be part of texts, so it is then a copy
function AddAll( extra as String[], texts as String[] mutable )
	for i = 0 to 50
		texts.append( "more" )
	next
	std.io.println( "{} {}", extra[0], texts.size( ) )
endfunction

class Buffer
	private var elements as Handle

	unsafe function Buffer( )
		elements = calloc( 4, 8 )
		copy_to_handle( { 10, 20, 30, 40 } as Int64[], elements )
	endfunction

	unsafe function ~Buffer( )
		free( elements )
	endfunction

	' What work is given refers to the memory
	unsafe function read( of F )( count as Int64, work as F )
		work( std.sys.view( Int64, elements, count ) )
	endfunction

	unsafe function set( index as Int64, value as Int64 )
		std.sys.store( std.sys.offset( elements, index * 8 ), value )
	endfunction

	unsafe function same( ) as Boolean
		return std.sys.view( Int64, elements, 4 )[2] = 30
	endfunction

	unsafe function copy( ) as Int64[]
		return std.sys.view( Int64, elements, 2 )
	endfunction

	unsafe function shift( )
		copy_to_handle( std.sys.view( Int64, elements, 3 ), std.sys.offset( elements, 8 ) )
	endfunction
endclass

unsafe function Main( ) as Int32
	var numbers = { 1, 2, 3, 4 } as Int64[]
	std.io.println( "{} {} {}", std.sys.view( numbers, 3 ).size( ), Total( std.sys.view( numbers, 3 ) ), Buffer( ).same( ) )

	var b as Buffer
	b.read( 3, function( v ) std.io.println( "{} {} {}", Total( v ), v[1], v.size( ) ) )

	' A copy has its own elements, and a view does not
	var copy = std.sys.view( numbers, 2 )
	var kept = Kept( std.sys.view( numbers, 2 ) )
	numbers[0] = 99
	std.io.println( "{} {} {}", copy[0], std.sys.view( numbers, 1 )[0], kept.size( ) )
	copy = std.sys.view( numbers, 4 )
	copy.append( 5 )
	std.io.println( "{} {}", copy[0], copy.size( ) )

	' Text, whose arrays can borrow from literals, and a fixed array
	var units as Char8[const 5]
	var n = 0
	foreach u in "hello".code_units( )
		units[n] = u
		n = n + 1
	next
	var text = String( std.sys.view( units, 3 ) )
	units[0] = units[1]
	std.io.println( "{} {}", text, text.size( ) )

	b.set( 0, 7 )
	b.set( 1, 8 )
	b.set( 2, 9 )
	b.set( 3, 4 )
	b.read( 4, function( v ) std.io.println( "{} {} {} {}", v[0], v[1], v[2], v[3] ) )
	b.shift( )
	b.read( 4, function( v ) std.io.println( "{} {} {} {}", v[0], v[1], v[2], v[3] ) )

	' Memory used as other types
	var memory = calloc( 1, 16 )
	std.sys.store( memory, 2 as UInt8 )
	std.sys.store( std.sys.offset( memory, 1 ), 1 as UInt8 )
	std.sys.store( std.sys.offset( memory, 3 ), 1.5 )
	std.io.println( "{} {}", std.sys.view( UInt16, memory, 1 )[0], std.sys.view( Float64, std.sys.offset( memory, 3 ), 1 )[0] )
	free( memory )

	var texts = { "x", "a text that is long enough to be on the heap", "y" } as String[]
	var count = 0
	var last = ""
	foreach t in std.sys.view( texts, 2 )
		count = count + 1
		last = t
	next
	std.io.println( "{} {}", count, last )
	std.io.println( "{} {}", std.sys.view( numbers, 0 ).size( ), b.copy( ).size( ) + 2 )

	AddAll( std.sys.view( texts, 2 ), texts )
	texts.append_all( std.sys.view( texts, 2 ) )
	std.io.println( "{} {}", texts[53], texts.size( ) )
	return 0
endfunction
