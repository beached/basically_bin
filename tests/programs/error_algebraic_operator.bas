' EXPECT: error are for floating point numbers, not Int64
function Main(args as String[]) as Int32
    var a = 4
    a = a alg_add a
    return 0
endfunction
