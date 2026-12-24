' EXPECT: exit 0
' OUTPUT: 10.0
' OUTPUT: 0.0 1.0 2.0 3.0 4.0
alias Float64x4 = std.simd.Float64x4

const Size = 5

function Fill(values as Float64[const Size] mutable)
    std.simd.store(Float64x4(1.0, 2.0, 3.0, 4.0), values, 1)
endfunction

function Main( ) as Int32
    var values as Float64[const Size]
    Fill(values)
    std.io.println("{}", std.simd.sum(Float64x4(values, 1)))
    std.io.println("{} {} {} {} {}", values[0], values[1], values[2], values[3], values[4])
    return 0
endfunction
