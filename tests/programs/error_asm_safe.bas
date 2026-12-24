' EXPECT: error ASM is an unsafe operation, so it can only be used in an UNSAFE FUNCTION
' Assembly can do anything, so only UNSAFE functions can have it
function Main( args as String[] ) as Int32
	asm "nop"
	return 0
endfunction
