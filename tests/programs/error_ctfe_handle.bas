' EXPECT: error CONST h cannot be worked out while compiling, as its value is a Handle: a Handle cannot be a constant
declare function malloc lib "c" ( size as UInt64 ) as Handle

unsafe function Make( ) as Handle
	return malloc( 8 )
endfunction

const h = Make( )

function Main( args as String[] ) as Int32
	return 0
endfunction
