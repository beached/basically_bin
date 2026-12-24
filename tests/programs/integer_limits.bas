' EXPECT: exit 0
' OUTPUT: -128 127 0 255
' OUTPUT: -32768 32767 0 65535
' OUTPUT: -2147483648 2147483647 0 4294967295
' OUTPUT: -9223372036854775808 9223372036854775807 0 18446744073709551615
' OUTPUT: -170141183460469231731687303715884105728 170141183460469231731687303715884105727 0 340282366920938463463374607431768211455
' OUTPUT: 127 10 3 highest
' Min and Max are constants of the integer types, and of what stands for one
class Limits( of T )
	var lowest = T.Min

	function highest( ) as T
		return T.Max
	endfunction
endclass

class Sizes
	const Max = 10
endclass

enum Level
	Low
	Max = 3
endenum

function Show( S as Type const, U as Type const )
	alias Signed = S
	std.io.println( "{} {} {} {}", Signed.Min, S.Max, Limits( of U )( ).lowest, Limits( of U )( ).highest( ) )
endfunction

function Main( ) as Int32
	Show( Int8, UInt8 )
	Show( Int16, UInt16 )
	Show( Int32, UInt32 )
	Show( Int64, UInt64 )
	Show( Int128, UInt128 )
	const most = Int8.Max
	var cells as Int64[const most]
	var text = "not taken"
	switch 2147483647 as Int32
		case Int32.Max
			text = "highest"
	endswitch
	std.io.println( "{} {} {} {}", cells.size( ), Sizes.Max, Level.Max as UInt8, text )
	return 0
endfunction
