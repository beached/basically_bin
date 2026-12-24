' EXPECT: trap
' Assignment destroys the old value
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

function Main( ) as Int32
	var g = Guard( true )
	g = Guard( false )
	return 0
endfunction
