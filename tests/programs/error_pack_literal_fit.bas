' EXPECT: error The literal does not fit in UInt8
' A literal passed on through a pack is checked where it arrives
function Small( value as UInt8 ) as UInt8
	return value
endfunction

function PassOn( ...args ) as UInt8
	return Small( ...args )
endfunction

function Main( args as String[] ) as Int32
	return PassOn( 300 ) as Int32
endfunction
