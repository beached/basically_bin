' EXPECT: exit 0
' OUTPUT: -0.169075164
' OUTPUT: -0.169087605
alias simd = std.simd
alias Vec = simd.Float64x4

const N = 5
const PI = 3.141592653589793
const SOLAR_MASS = 4.0 * PI * PI
const DAYS_PER_YEAR = 365.24
const PAIRS = N * (N - 1) / 2
const PADDED_PAIRS = ((PAIRS + 3) / 4) * 4

function ReciprocalSqrt(s as Vec) as Vec
    ' Refined by the steps after it
    var q = std.math.reciprocal_sqrt_estimate(s as simd.Float32x4)

    var x = q as Vec
    var y = s * x * x

    var a = 0.375 * y * y
    var b = 1.25 * y - 1.875

    return x * (a - b)
endfunction

function SumFour(a as Vec, b as Vec,
                 c as Vec, d as Vec) as Vec

    var t0 = simd.shuffle(a, b, 0, 4, 2, 6) + simd.shuffle(a, b, 1, 5, 3, 7)
    var t1 = simd.shuffle(c, d, 0, 4, 2, 6) + simd.shuffle(c, d, 1, 5, 3, 7)

    var y0 = simd.shuffle(t0, t1, 2, 3, 4, 5)
    var y1 = simd.shuffle(t0, t1, 0, 1, 6, 7)

    return y0 + y1
endfunction

function Kernel(
    r as Vec[const PADDED_PAIRS] mutable,
    w as Float64[const PADDED_PAIRS] mutable,
    p as Vec[const N]
)
    var k = 0

    for i = 1 to N
        for j = 0 to i
            r[k] = p[i] - p[j]
            k = k + 1
        next
    next

    for k = 0 to PAIRS step 4
        var x0 = r[k]     * r[k]
        var x1 = r[k + 1] * r[k + 1]
        var x2 = r[k + 2] * r[k + 2]
        var x3 = r[k + 3] * r[k + 3]

        var z = ReciprocalSqrt(SumFour(x0, x1, x2, x3))

        simd.store(z, w, k)
    next
endfunction

function Energy(
    m as Float64[const N],
    p as Vec[const N],
    v as Vec[const N]
) as Float64

    var e = 0.0

    var r as Vec[const PADDED_PAIRS]
    var w as Float64[const PADDED_PAIRS]

    for k = N to N + 3
        r[k] = Vec(0.0)
    next

    for k = 0 to N
        r[k] = v[k] * v[k]
    next

    for k = 0 to N step 4
        var z = SumFour(
            r[k],
            r[k + 1],
            r[k + 2],
            r[k + 3]
        )

        simd.store(z, w, k)
    next

    for k = 0 to N
        e = e + 0.5 * m[k] * w[k]
    next

    for k = PAIRS to PADDED_PAIRS
        r[k] = Vec(1.0)
    next

    Kernel(r, w, p)

    var k = 0

    for i = 1 to N
        for j = 0 to i
            e = e - m[i] * m[j] * w[k]
            k = k + 1
        next
    next

    return e
endfunction

function Advance(
        n as Int32,
        dt as Float64,
        m as Float64[const N],
        p as Vec[const N] mutable,
        v as Vec[const N] mutable
    )
    var r as Vec[const PADDED_PAIRS]
    var w as Float64[const PADDED_PAIRS]

    for k = PAIRS to PADDED_PAIRS
        r[k] = Vec(1.0)
    next

    var rm as Vec[const N]

    for i = 0 to N
        rm[i] = Vec(m[i])
    next

    for s = 0 to n
        Kernel(r, w, p)

        for k = 0 to PAIRS step 4
            var x = Vec(w, k)
            var y = x * x
            var z = x * dt

            simd.store(y * z, w, k)
        next

        var k = 0

        for i = 1 to N
            for j = 0 to i
                var t = r[k] * w[k]

                v[i] = v[i] alg_sub t alg_mul rm[j]
                v[j] = v[j] alg_add t alg_mul rm[i]

                k = k + 1
            next
        next

        for i = 0 to N
            p[i] = p[i] alg_add v[i] alg_mul dt
        next
    next
endfunction

function Main(args as String[]) as Int32
    ' The number of steps, 1000 when not given
    var n = 1000 as Int32
    if args.size() > 1 then
        var parsed = std.numeric.from_chars(args[1], n)
        if not parsed.ok() or parsed.count <> args[1].size() then
            std.io.println("usage: nbody steps")
            return 1
        endif
    endif

    var m = {
        SOLAR_MASS,
        9.54791938424326609e-04 * SOLAR_MASS,
        2.85885980666130812e-04 * SOLAR_MASS,
        4.36624404335156298e-05 * SOLAR_MASS,
        5.15138902046611451e-05 * SOLAR_MASS
    } as Float64[const N]

    var p = {
        ' Sun
        Vec(0.0),

        ' Jupiter
        Vec(
            0.0,
             4.84143144246472090e+00,
            -1.16032004402742839e+00,
            -1.03622044471123109e-01
        ),

        ' Saturn
        Vec(
            0.0,
             8.34336671824457987e+00,
             4.12479856412430479e+00,
            -4.03523417114321381e-01
        ),

        ' Uranus
        Vec(
            0.0,
             1.28943695621391310e+01,
            -1.51111514016986312e+01,
            -2.23307578892655734e-01
        ),

        ' Neptune
        Vec(
            0.0,
             1.53796971148509165e+01,
            -2.59193146099879641e+01,
             1.79258772950371181e-01
        )
    } as Vec[const N]

    var v = {
        ' Sun
        Vec(0.0),

        ' Jupiter
        Vec(
            0.0,
             1.66007664274403694e-03,
             7.69901118419740425e-03,
            -6.90460016972063023e-05
        ) * DAYS_PER_YEAR,

        ' Saturn
        Vec(
            0.0,
            -2.76742510726862411e-03,
             4.99852801234917238e-03,
             2.30417297573763929e-05
        ) * DAYS_PER_YEAR,

        ' Uranus
        Vec(
            0.0,
             2.96460137564761618e-03,
             2.37847173959480950e-03,
            -2.96589568540237556e-05
        ) * DAYS_PER_YEAR,

        ' Neptune
        Vec(
            0.0,
             2.68067772490389322e-03,
             1.62824170038242295e-03,
            -9.51592254519715870e-05
        ) * DAYS_PER_YEAR
    } as Vec[const N]

    ' Offset momentum
    var o = Vec(0.0)

    for i = 0 to N
        o = o + m[i] * v[i]
    next

    v[0] = o * (-1.0 / SOLAR_MASS)

    std.io.println("{:.9}", Energy(m, p, v))

    Advance(n, 0.01, m, p, v)

    std.io.println("{:.9}", Energy(m, p, v))

    return 0
endfunction
