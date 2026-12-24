' EXPECT: exit 0
' OUTPUT: 2 3 5 7 11 5 5 3
' OUTPUT: 28 126 41 2
' OUTPUT: Int64[const 5] Int32[const 3] UInt8[const 2, 3] 6 true 2.5
' OUTPUT: 8 4
' OUTPUT: decided
' OUTPUT: 11
' Array constants are fixed arrays in read-only data.  Elements at constant
' indices, and size( ), are constants: they can be sizes and decide an IF
const primes = { 2, 3, 5, 7, 11 }
const small = { 1, 2, 3 } as Int32[]
const grid = { 1, 2, 3, 4, 5, 6 } as UInt8[const 2, 3]
const flags = { TRUE, FALSE, TRUE }
const three = primes[1]

class Table
	const sizes = { 4, 8 }
	var cells as Int64[const sizes[1]]
endclass

function Total( values as Int64[] ) as Int64
	var sum = 0
	foreach v in values
		sum = sum + v
	next
	return sum
endfunction

function Main( args as String[] ) as Int32
	const local = { 1.5, 2.5 }
	var buffer as Int32[const primes[2]]
	var copy = primes
	copy[0] = 100
	var growing = primes as Int64[]
	growing.append( 13 )
	var text = ""
	foreach p in primes
		text = text + p as String + " "
	next
	std.io.println( "{}{} {} {}", text, primes.size( ), buffer.size( ), three )
	std.io.println( "{} {} {} {}", Total( primes ), Total( copy ), Total( growing ), primes[0] )
	std.io.println( "{} {} {} {} {} {}", std.refl.typename( primes ), std.refl.typename( small ), std.refl.typename( grid ), grid[1, 2], flags[2], local[1] )
	var t = Table( )
	std.io.println( "{} {}", t.cells.size( ), Table.sizes[0] )
	if primes[4] = 11 then
		std.io.println( "decided" )
	endif
	if primes[2] = 6 or primes.size( ) <> 5 then
		std.io.println( "never: decided when compiling, so this is not even generated" )
	endif
	var i = args.size( ) + 3
	std.io.println( primes[i] as String )
	return 0
endfunction
