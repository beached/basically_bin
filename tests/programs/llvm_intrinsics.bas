' EXPECT: exit 0
' OUTPUT: 16
' OUTPUT: (1, 2, 3, 8)
' OUTPUT: 128 878082202
' OUTPUT: 31 2.0
' OUTPUT: (7, 6, 5, 4, 3, 2, 1, 0)
' LLVM's intrinsics, declared with their names and called from UNSAFE
' functions
alias simd = std.simd

' An overloaded intrinsic takes its types from the declaration
declare function PopCount intrinsic "llvm.ctpop" ( value as UInt64 ) as UInt64
declare function PopCounts intrinsic "llvm.ctpop" ( values as simd.UInt32x4 ) as simd.UInt32x4
' or the name can have LLVM's suffix for them
declare function Reverse intrinsic "llvm.bitreverse.i8" ( value as UInt8 ) as UInt8
declare function FunnelLeft intrinsic "llvm.fshl" ( high as UInt32, low as UInt32, amount as UInt32 ) as UInt32
' zero_is_poison must be a constant, as LLVM needs it when compiling
declare function LeadingZeros intrinsic "llvm.ctlz" ( value as UInt32, zero_is_poison as Boolean ) as UInt32
declare function CopySign intrinsic "llvm.copysign" ( magnitude as Float64, sign as Float64 ) as Float64
' A CPU's own instructions
declare function Permute intrinsic "llvm.x86.avx2.permd" ( values as simd.Int32x8, order as simd.Int32x8 ) as simd.Int32x8
declare function Table intrinsic "llvm.aarch64.neon.tbl1" ( table as simd.UInt8x16, lanes as simd.UInt8x16 ) as simd.UInt8x16

' A safe function can call an UNSAFE one that wraps an intrinsic
unsafe function Bits( value as UInt64 ) as UInt64
	return PopCount( value )
endfunction

' std.target.has is a constant, so only the branch for the CPU being compiled
' for is generated, and the others can use another CPU's intrinsics
unsafe function Reversed( values as simd.Int32x8 ) as simd.Int32x8
	if std.target.has( "avx2" ) then
		return Permute( values, simd.Int32x8( 7, 6, 5, 4, 3, 2, 1, 0 ) )
	endif
	if std.target.has( "neon" ) then
		var low = simd.shuffle( values, 3, 2, 1, 0 )
		var high = simd.shuffle( values, 7, 6, 5, 4 )
		return simd.shuffle( high, low, 0, 1, 2, 3, 4, 5, 6, 7 )
	endif
	return simd.shuffle( values, 7, 6, 5, 4, 3, 2, 1, 0 )
endfunction

unsafe function Counts( ) as String
	return PopCounts( simd.UInt32x4( 1, 3, 7, 255 ) ) as String
endfunction

unsafe function Others( ) as String
	return Reverse( 1 ) as String + " " + FunnelLeft( &H12345678, &H9ABCDEF0, 8 ) as String
endfunction

unsafe function More( ) as String
	return LeadingZeros( 1, FALSE ) as String + " " + CopySign( -2.0, 1.0 ) as String
endfunction

function Main( ) as Int32
	std.io.println( Bits( &HFF00FF ) as String )
	std.io.println( Counts( ) )
	std.io.println( Others( ) )
	std.io.println( More( ) )
	std.io.println( Reversed( simd.Int32x8( 0, 1, 2, 3, 4, 5, 6, 7 ) ) as String )
	return 0
endfunction
