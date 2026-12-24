' EXPECT: exit 0
' OUTPUT: true true true true true true
alias simd = std.simd

' The estimate is only good to a few digits, and its digits differ between CPUs
function Close(estimate as Float32, value as Float32) as Boolean
    var exact = 1.0 as Float32 / std.math.sqrt(value)
    return std.math.abs(estimate - exact) <= exact * (0.01 as Float32)
endfunction

function Main( ) as Int32
    var one = Close(std.math.reciprocal_sqrt_estimate(4.0 as Float32), 4.0 as Float32)

    var two = std.math.reciprocal_sqrt_estimate(simd.Float32x2(4.0, 9.0))
    var two_ok = Close(two[0], 4.0 as Float32) and Close(two[1], 9.0 as Float32)

    var four = std.math.reciprocal_sqrt_estimate(simd.Float32x4(1.0, 4.0, 9.0, 16.0))
    var four_ok = Close(four[0], 1.0 as Float32) and Close(four[3], 16.0 as Float32)

    var eight = std.math.reciprocal_sqrt_estimate(
        simd.Float32x8(1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0))
    var eight_ok = Close(eight[0], 1.0 as Float32) and Close(eight[7], 8.0 as Float32)

    var sixteen = std.math.reciprocal_sqrt_estimate(simd.Float32x16(25.0))
    var sixteen_ok = Close(sixteen[0], 25.0 as Float32) and Close(sixteen[15], 25.0 as Float32)

    const Third = std.math.reciprocal_sqrt_estimate(9.0 as Float32)
    var constant_ok = Close(Third, 9.0 as Float32)

    std.io.println("{} {} {} {} {} {}", one, two_ok, four_ok, eight_ok, sixteen_ok, constant_ok)
    return 0
endfunction
