' EXPECT: trap
' A destructor runs at the end of its block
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
	if true then
		var g = Guard( true )
		_ = g
	endif
	return 0
endfunction
