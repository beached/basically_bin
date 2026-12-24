' EXPECT: exit 0
' OUTPUT: 10 2 3 4 -5 7 | 1 2 3 4 -5 7 
' OUTPUT: 1 2 3 4 -5 7 | 1 2 3 4 -5 7 9 
' OUTPUT: 100 2 3 4 -5 7 | 1 200 3 4 -5 7 | 1 2 3 4 -5 7 
' OUTPUT: 2 4 6 8 -10 14 
' OUTPUT: 0 2 3 4 -5 7 
' OUTPUT: 1 2 9 9 -5 7 
' OUTPUT: 1 2 3 4 -5 50 7
' OUTPUT: 1 2 0 
' OUTPUT: 7 2 3 4 -5 1 
' OUTPUT: 1 | 1 2 3 4 -5 7 
' OUTPUT: true 0.5 1 2 3 4 -5 7 
' Array literals of constants are in read-only data, which arrays borrow.
' Every way of changing one copies it first, so the data never changes: each
' Fresh( ) is the same.  A missed copy would crash, as the data is read-only
alias simd = std.simd

declare function memset lib "c" ( values as Int64[] mutable, value as Int32, count as UInt64 ) as Handle

const seven = 7

function Fresh( ) as Int64[]
	return { 1, 2, 3, 4, -5, seven }
endfunction

function Show( values as Int64[] ) as String
	var text = ""
	foreach v in values
		text = text + v as String + " "
	next
	return text
endfunction

function ChangeFirst( values as Int64[] mutable )
	values[0] = 100
endfunction

function ChangeCopy( values as Int64[] ) as String
	values[1] = 200
	return Show( values )
endfunction

unsafe function Main( ) as Int32
	var a = Fresh( )
	a[0] = 10
	std.io.println( "{}| {}", Show( a ), Show( Fresh( ) ) )
	var b = Fresh( )
	var c = b
	c.append( 9 )
	std.io.println( "{}| {}", Show( b ), Show( c ) )
	var d = Fresh( )
	ChangeFirst( d )
	std.io.println( "{}| {}| {}", Show( d ), ChangeCopy( Fresh( ) ), Show( Fresh( ) ) )
	var e = Fresh( )
	foreach v in e
		v = v * 2
	next
	std.io.println( Show( e ) )
	var f = Fresh( )
	var unused = memset( f, 0, 8 )
	_ = unused
	std.io.println( Show( f ) )
	var g = Fresh( )
	simd.store( simd.Int64x2( 9 ), g, 2 )
	std.io.println( Show( g ) )
	var h = Fresh( )
	var last = h.pop( )
	h.append( 50 )
	std.io.println( "{}{}", Show( h ), last )
	var i = Fresh( )
	i.resize( 2 )
	i.resize( 3 )
	std.io.println( Show( i ) )
	var j = Fresh( )
	swap( j[0], j[5] )
	std.io.println( Show( j ) )
	var k = Fresh( )
	k.clear( )
	k.append( 1 )
	std.io.println( "{}| {}", Show( k ), Show( Fresh( ) ) )
	var flags = { TRUE, FALSE } as Boolean[]
	flags[1] = TRUE
	var floats = { 1.5, 2.5 }
	floats.insert( 0, 0.5 )
	std.io.println( "{} {} {}", flags[1], floats[0], Show( Fresh( ) ) )
	return 0
endfunction
