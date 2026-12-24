' EXPECT: exit 0
' OUTPUT: -7 -128 -9223372036854775808
' OUTPUT: equal below lowest
' OUTPUT: version -7
' OUTPUT: version -128
' OUTPUT: version -9223372036854775808
' OUTPUT: running -7
' OUTPUT: minus
' OUTPUT: range
' OUTPUT: 7 7
' OUTPUT: -128 true
' Negative constants are worked out when compiling, as positive ones are: what
' an IF or SWITCH decides, CONST parameters, and sizes that use them
const seven = -7
const low8 = -128 as Int8
const low64 = -9223372036854775808

function Version( n as Int64 const ) as String
	if std.refl.can_evaluate( n ) then
		return "version " + n as String
	endif
	return "running " + n as String
endfunction

function Below( n as Int128 const ) as Boolean
	return n < -9223372036854775808 as Int128
endfunction

function Main( ) as Int32
	std.io.println( "{} {} {}", seven, low8, low64 )
	var text = ""
	if seven = -7 then
		text = "equal"
	else
		text = "not taken 1"
	endif
	if seven < -6 and not ( seven < -7 ) then
		text = text + " below"
	else
		text = text + " not taken 2"
	endif
	if low64 < -9223372036854775807 and low8 = -128 as Int8 then
		text = text + " lowest"
	else
		text = text + " not taken 3"
	endif
	std.io.println( text )
	std.io.println( Version( -7 ) )
	std.io.println( Version( low8 ) )
	std.io.println( Version( low64 ) )
	var n = -7
	std.io.println( Version( n ) )
	switch seven
		case 7
			std.io.println( "not taken 4" )
		case -7
			std.io.println( "minus" )
	endswitch
	switch seven
		case -5 to -1
			std.io.println( "not taken 5" )
		case -9 to -6
			std.io.println( "range" )
	endswitch
	var a as Int64[const 10 + -3]
	var b as Int64[const -seven]
	std.io.println( "{} {}", a.size( ), b.size( ) )
	' The lowest value has no positive one, and a value
	' below Int64's is not cut short
	const wrapped = low8.negate_wrapped( )
	std.io.println( "{} {}", wrapped, Below( -18446744073709551615 ) )
	return 0
endfunction
