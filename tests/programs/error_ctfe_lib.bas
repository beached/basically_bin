' EXPECT: error CONST x cannot be worked out while compiling: it calls the LIB function abs from "c", reached from Absolute
' LIB functions cannot run while compiling
declare function abs lib "c" ( value as Int32 ) as Int32

unsafe function Absolute( ) as Int32
	return abs( -3 )
endfunction

const x = Absolute( )

function Main( args as String[] ) as Int32
	return 0
endfunction
