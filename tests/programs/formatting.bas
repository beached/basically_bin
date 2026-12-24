' EXPECT: exit 0
' OUTPUT: 1 + 2 = 3
' OUTPUT: b a {x} a
' OUTPUT: no new line 42
' OUTPUT: Point { x = 1, y = 2.5 }
' OUTPUT: $12.34 and {1, 2, 3}
' OUTPUT: Line { a = Point { x = 1, y = 2.5 }, tags = {p, q} }
' OUTPUT: literal {braces} stay
' OUTPUT: 42 true 1.5 Empty { }
' OUTPUT: {0, 1, 2, 0} (1.0, 2.0, 3.0, 4.0) <Handle>
' OUTPUT: unused: 7
' OUTPUT: π = 3.14
' OUTPUT: [   42] [42   ] [ 42  ] [   ab]
' OUTPUT: [***mid***] [→→→7] [-0042] [+3] [+0003]
' OUTPUT: ff FF 0xff 10 0b101 0x000000ff
' OUTPUT: -ff 11001000
' OUTPUT: 3.14 2    3.142 -0003.14 1.2345e+03 1.234e+03
' OUTPUT: 0.100 1.2 [he    ]
' OUTPUT:    1|1   |2.00
' OUTPUT: {3, 4}
' OUTPUT:     {3, 4}
' std.format and std.io.print/PrintLn: {} is the next argument, {n} argument n,
' and a value's text is its AS String, its elements, or its public members
class Point
	var x = 1
	var y = 2.5
endclass

class Money
	var cents = 1234

	operator as String
		return "$" + ( cents / 100 ) as String + "." + ( cents % 100 ) as String
	endoperator
endclass

class Line
	var a = Point( )
	var tags = { "p", "q" }
	private var hidden = 3
endclass

class Empty
endclass

' A container: size( ) and OPERATOR [] show its elements
class Stack
	var items = { 3, 4 }

	function size( ) as Int64
		return items.size( )
	endfunction

	operator []( n as Int64 ) as Int64
		return items[n]
	endoperator
endclass

unsafe function Main( ) as Int32
	std.io.println( std.format( "{} + {} = {}", 1, 2, 3 ) )
	std.io.println( "{1} {0} {{x}} {}", "a", "b" )
	std.io.print( "no new line " )
	std.io.print( "{}{}", 4, 2 )
	std.io.println( )
	std.io.println( Point( ) )
	std.io.println( "{} and {}", Money( ), { 1, 2, 3 } )
	std.io.println( Line( ) )
	' One argument is not a format
	std.io.println( "literal {braces} stay" )
	std.io.println( "{} {} {} {}", 42, true, 1.5, Empty( ) )
	' A fixed array's elements, last index fastest
	var grid as Int64[const 2, 2]
	grid[0, 1] = 1
	grid[1, 0] = 2
	var h as Handle
	std.io.println( "{} {} {}", grid, std.simd.Float32x4( 1.0, 2.0, 3.0, 4.0 ), h )
	std.io.println( "unused: {0}", 7, 8 )
	std.io.println( "{} = {}", "π", 3.14 )
	' Specs: [[fill]align][+][#][0][width][.precision][type]
	std.io.println( "[{:5}] [{:<5}] [{:^5}] [{:>5}]", 42, 42, 42, "ab" )
	std.io.println( "[{:*^9}] [{:→>4}] [{:05}] [{:+}] [{:+05}]", "mid", 7, -42, 3, 3 )
	std.io.println( "{:x} {:X} {:#x} {:o} {:#b} {:#010x}", 255, 255, 255, 8, 5, 255 )
	std.io.println( "{:x} {:b}", -255, 200 as UInt8 )
	std.io.println( "{:.2} {:.0} {:8.3} {:08.2} {:e} {:.3e}", 3.14159, 2.5, 3.14159, -3.14159, 1234.5, 1234.5 )
	std.io.println( "{:.3} {:.1} [{:6.2}]", 0.1 as Float32, 1.25 as Float32, "hello" )
	std.io.println( "{0:>4}|{0:<4}|{1:.2}", 1, 2.0 )
	std.io.println( Stack( ) )
	std.io.println( "{:>10}", Stack( ) )
	return 0
endfunction
