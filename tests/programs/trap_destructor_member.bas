' EXPECT: trap
' Destroying an object destroys its members
class Guard
	var armed = false

	function Guard( a as Boolean )
		armed = a
	endfunction

	function ~Guard( )
		if armed then
			precondition_violation( )
		endif
	endfunction

	function Disarm( )
		armed = false
	endfunction
endclass

class Holder
	var g = Guard( true )
endclass

function Main( ) as Int32
	var h as Holder
	_ = h
	return 0
endfunction
