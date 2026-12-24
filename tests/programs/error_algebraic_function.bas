' EXPECT: error Float64 has no member function algebraic_modulus
function Main(args as String[]) as Int32
    var a = 4.0
    a = a.algebraic_modulus(a)
    return 0
endfunction
