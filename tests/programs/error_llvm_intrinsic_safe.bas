' EXPECT: error Calling PopCount is an unsafe operation, so it can only be done in an UNSAFE FUNCTION
declare function PopCount intrinsic "llvm.ctpop" ( value as UInt64 ) as UInt64

function Main( args as String[] ) as Int32
	return PopCount( 1 ) as Int32
endfunction
