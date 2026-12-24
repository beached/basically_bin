' EXPECT: error INTRINSIC "llvm.ctpopp" of PopCount is not one of LLVM's intrinsics
declare function PopCount intrinsic "llvm.ctpopp" ( value as UInt64 ) as UInt64

unsafe function Main( args as String[] ) as Int32
	return PopCount( 1 ) as Int32
endfunction
