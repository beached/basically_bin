' EXPECT: error In FUNCTION Doubled: No OPERATOR matches the arguments of +
' After std.refl.valid finds Doubled( p ) does not check, calling it reports
' the error
class Plain
	var n = 1
endclass

function Doubled( value )
	return value + value
endfunction

function Main( args as String[] ) as Int32
	var p as Plain
	var ok = std.refl.valid( Doubled( p ) )
	var q = Doubled( p )
	return 0
endfunction
