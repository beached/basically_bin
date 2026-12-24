' EXPECT: exit 3
' FLAGS: -O2
' A C function can end the program, so there is no warning
declare function CExit lib "c" alias "exit" ( code as Int32 )

unsafe function Leave( code as Int32 )
	CExit( code )
endfunction

function Main( ) as Int32
	var zero = 0
	Leave( 3 )
	return (10 / zero) as Int32
endfunction
