' EXPECT: trap
' Destroying an array destroys its elements
class Guard
	var armed = false

	function Arm( )
		armed = true
	endfunction

	function ~Guard( )
		if armed then
			precondition_violation( )
		endif
	endfunction
endclass

function Main( ) as Int32
	if true then
		var guards = Guard[3]
		guards[1].Arm( )
	endif
	return 0
endfunction
