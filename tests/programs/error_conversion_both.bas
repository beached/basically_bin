' EXPECT: error For the conversion from Celsius to Kelvin, CLASS Celsius has OPERATOR AS Kelvin and CLASS Kelvin has a constructor taking a Celsius.  Declare it once
class Kelvin
	var degrees = 0.0

	function Kelvin( )
	endfunction

	function Kelvin( c as Celsius )
		degrees = c.degrees + 273.15
	endfunction
endclass

class Celsius
	var degrees = 0.0

	operator as Kelvin
		var k as Kelvin
		k.degrees = degrees + 273.15
		return k
	endoperator
endclass

function Main( args as String[] ) as Int32
	var c as Celsius
	var k = c as Kelvin
	return 0
endfunction
