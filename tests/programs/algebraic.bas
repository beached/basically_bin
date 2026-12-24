' EXPECT: exit 0
' OUTPUT: 7.0 1.0 12.0 1.3333333333333333
' OUTPUT: 7.0 14.0
' OUTPUT: 10.0 -2.0
' OUTPUT: 10.0 -2.0 1.0 0.5
' OUTPUT: 8.0 -4.0 5.0 6.0
alias simd = std.simd

function Main(_ as String[]) as Int32
    var a = 4.0
    var b = 3.0
    std.io.println("{} {} {} {}",
        a.algebraic_add(b), a.algebraic_subtract(b), a.algebraic_multiply(b), a.algebraic_divide(b))

    var c = 3.5 as Float32
    std.io.println("{} {}", c.algebraic_add(c), c.algebraic_multiply(4.0))

    var v = simd.Float64x2(4.0, -2.0)
    var w = v.algebraic_add(v.algebraic_multiply(1.5))
    std.io.println("{} {}", w[0], v.algebraic_multiply(1.0)[1])
    ' The operators: alg_mul and alg_div bind tighter, and they go left to right
    var alg_add = 2.0
    std.io.println("{} {} {} {}",
        a alg_add alg_add alg_mul b, a alg_sub alg_add alg_mul b,
        alg_add-1.0, 1.0 alg_div alg_add)

    var n = 2.0 alg_mul v
    std.io.println("{} {} {} {}", n[0], n[1], c alg_add 1.5, a alg_add alg_add)

    return 0
endfunction
