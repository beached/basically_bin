' EXPECT: error Calling std.sys.syscall is an unsafe operation, so it can only be done in an UNSAFE FUNCTION
' A system call can do anything, so only UNSAFE functions can make one
function Main( args as String[] ) as Int32
	return std.sys.syscall( 39 ) as Int32
endfunction
