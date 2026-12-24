' EXPECT: error INTRINSIC "llvm.x86.avx2.permd" of Permute is declared as i32 (i32), which is not its signature: LLVM's is <8 x i32> (<8 x i32>, <8 x i32>)
declare function Permute intrinsic "llvm.x86.avx2.permd" ( value as Int32 ) as Int32

unsafe function Main( args as String[] ) as Int32
	return Permute( 1 )
endfunction
