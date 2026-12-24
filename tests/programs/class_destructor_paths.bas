' EXPECT: exit 0
' Objects that are disarmed before they die, or moved, never trap: a returned local is moved, not destroyed, and every path destroys each object once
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

function Make( ) as Guard
	var g = Guard( true )
	return g
endfunction

function Early( n as Int32 ) as Int32
	var g = Guard( false )
	_ = g
	for i = Int32( 0 ) to 10
		var inner = Guard( false )
		_ = inner
		if i = n then
			return i
		endif
		if i = 2 then
			continue
		endif
	next
	return -1
endfunction

function Main( ) as Int32
	var g = Make( )
	g.Disarm( )
	if Early( 4 ) <> 4 or Early( 20 ) <> -1 then
		return 1
	endif
	return 0
endfunction
