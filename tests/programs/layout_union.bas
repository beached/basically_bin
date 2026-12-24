' EXPECT: exit 0
' OUTPUT: 0 0 0
' OUTPUT: 1065353216 63 128
' OUTPUT: 1.5 1.5 0
' OUTPUT: 65 66 16961
' OUTPUT: 7 9 7
' OUTPUT: 3 4 4
' OUTPUT: 128 255
' OUTPUT: 42 1
class Number layout union
	var whole as UInt32
	var real as Float32
	var bytes as Byte[const 4]

	function Number( real as Float32 )
		self.real = real
	endfunction

	function Number( )
	endfunction

	' Assigning is safe, and reading is not
	unsafe function first( ) as Byte
		return bytes[0]
	endfunction
endclass

class Pair layout c
	var a as Int32
	var b as Int32
endclass

class Either layout union
	var pair as Pair
	var both as Int64
endclass

' With a union as part of it, and one of more than one word
class Mixed
	var name = "x"
	var id = 7
	var value as Number
endclass

class Wide layout union
	var words as UInt64[const 3]
	var bytes as UInt8[const 24]
endclass

class Raw( of T ) layout union
	var value as T
	var bytes as Byte[const 8]
endclass

function Store( n mutable, value as UInt32 )
	n.whole = value
	n.bytes[1] = ( 66 as UInt8 ) as Byte
endfunction

unsafe function Main( ) as Int32
	var n as Number
	std.io.println( "{} {} {}", n.whole, n.real as Int64, n.bytes[3] as UInt8 )
	n.real = 1.0 as Float32
	std.io.println( "{} {} {}", n.whole, n.bytes[3] as UInt8, n.bytes[2] as UInt8 )

	var other = Number( 1.5 as Float32 )
	var copy = other
	other.whole = 0
	std.io.println( "{} {} {}", copy.real, ( copy ).real, other.whole )
	Store( n, 65 )
	std.io.println( "{} {} {}", n.first( ) as UInt8, n.bytes[1] as UInt8, n.whole )

	var m as Mixed
	m.value.whole = 9
	var moved = m
	std.io.println( "{} {} {}", moved.id, moved.value.whole, m.id )

	var e as Either
	e.pair.a = 3
	e.pair.b = 4
	std.io.println( "{} {} {}", e.pair.a, e.both >> 32, e.pair.b )

	var w as Wide
	w.words[2] = !( 0 as UInt64 )
	w.bytes[23] = 128
	var ws as Wide[]
	ws.append( w )
	std.io.println( "{} {}", ws[0].words[2] >> 56, ws[0].bytes[16] )

	var r as Raw( of Int64 )
	r.value = 42
	std.io.println( "{} {}", r.bytes[0] as UInt8, r.value - 41 )
	return 0
endfunction
