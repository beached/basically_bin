' EXPECT: exit 0
' OUTPUT: 49 16
' OUTPUT: 24.0 4.5
' OUTPUT: 10 5
' OUTPUT: 0
' OUTPUT: 1
' OUTPUT: 2
' OUTPUT: 1 2 3 5 8
' A callable that holds nothing is a C function pointer: a FUNCTION's name, a
' lambda that captures nothing, or an object of a CLASS with no members and an
' OPERATOR ()
declare function apply_twice lib "basically_test_abi" ( f as cfunction( v as Int64 ) as Int64, value as Int64 ) as Int64
declare function fold_doubles lib "basically_test_abi" ( f as cfunction( a as Float64, b as Float64 ) as Float64, values as Float64[] length count, count as Int32 ) as Float64
declare function count_matching lib "basically_test_abi" ( matches as cfunction( n as Int8 ) as Boolean, first as Int8, last as Int8 ) as Int32
declare function call_each lib "basically_test_abi" ( f as cfunction( n as Int32 ), count as Int32 ) as Int32
' C's qsort, whose comparison is given pointers to two elements
declare function qsort lib "c" ( values as Int32[] mutable, count as UInt64, size as UInt64, compare as cfunction( a as Handle, b as Handle ) as Int32 )

function Square( v as Int64 ) as Int64
	return v * v
endfunction

class Add
	operator ()( a as Float64, b as Float64 ) as Float64
		return a + b
	endoperator
endclass

' Reads the Int32 a Handle points to
unsafe function At( h as Handle ) as Int32
	var value = Int32[1]
	copy_from_handle( h, 1, value )
	return value[0]
endfunction

unsafe function Compare( a as Handle, b as Handle ) as Int32
	var x = At( a )
	var y = At( b )
	if x < y then
		return -1
	elseif x > y then
		return 1
	endif
	return 0
endfunction

unsafe function Main( ) as Int32
	std.io.println( "{} {}", apply_twice( function( v ) v * 7, 1 ), apply_twice( Square, 2 ) )
	var sum = fold_doubles( Add( ), { 1.5, 2.5, 20.0 } )
	std.io.println( "{} {}", sum, fold_doubles( function( a, b ) std.math.max( a, b ), { 1.0, 4.5, 2.0 } ) )
	var count = count_matching( function( n ) n >= 0, -10, 9 )
	std.io.println( "{} {}", count, count_matching( function( n ) ( n % 2 = 0 and n > 0 ), -10, 10 ) )
	_ = call_each( function( n ) std.io.println( n as String ), 3 )
	var values = { 5, 3, 8, 1, 2 } as Int32[]
	qsort( values, values.size( ) as UInt64, 4, Compare )
	var text = values[0] as String
	for n = 1 to values.size( )
		text = text + " " + values[n] as String
	next
	std.io.println( text )
	return 0
endfunction
