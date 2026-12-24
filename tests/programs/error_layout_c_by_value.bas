' EXPECT: error DECLARE FUNCTION abs: BYVALUE applies to a LAYOUT C class, not the Int32 value
' Numbers are always passed by value, so BYVALUE is only for classes
declare function abs lib "c" ( value as Int32 byvalue ) as Int32

function Main( args as String[] ) as Int32
	return 0
endfunction
