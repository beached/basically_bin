' EXPECT: exit 0
' x AS Type calls x's OPERATOR AS Type, or else a constructor of Type that
' takes x.  A constructor with an untyped parameter is the fallback
class Fahrenheit
	var degrees = 0.0
endclass

class Text
	var kind = Int64( 0 )

	function Text( _ as Int64 )
		kind = 1
	endfunction

	function Text( _ )
		kind = 2
	endfunction
endclass

class Celsius
	private var degrees = 0.0

	function Celsius( d as Float64 )
		degrees = d
	endfunction

	operator as Fahrenheit
		var f as Fahrenheit
		f.degrees = degrees * 9.0 / 5.0 + 32.0
		return f
	endoperator

	operator as Float64
		return degrees
	endoperator

	operator as Text
		var t = Text( 0 )
		t.kind = 3
		return t
	endoperator
endclass

function Main( ) as Int32
	' Float64 to Celsius is Celsius's constructor
	var c = 100.0 as Celsius
	var f = c as Fahrenheit
	if f.degrees <> 212.0 or c as Float64 <> 100.0 then
		return 1
	endif
	' Conversions are made one at a time, as written
	if ( 0.0 as Celsius ) as Fahrenheit is Fahrenheit = false then
		return 2
	endif
	' A value converts to its own type
	var same = c as Celsius
	if same as Float64 <> 100.0 then
		return 3
	endif
	' The typed constructor before the untyped one, and OPERATOR AS before the
	' untyped constructor
	var n = 5
	if ( n as Text ).kind <> 1 or ( true as Text ).kind <> 2 or ( c as Text ).kind <> 3 then
		return 4
	endif
	return 0
endfunction
