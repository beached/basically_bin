' EXPECT: exit 0
' OUTPUT: arr=1,20,30,4
' OUTPUT: foreach=2,40,60,8
' OUTPUT: str=hAllo
' OUTPUT: fixed=1,99,88,4
' OUTPUT: custom=10,200,300,40
' OUTPUT: grid2d=0,0,11,12,13,14,0,22,23,0
' OUTPUT: cube3d=77,88,99
' OUTPUT: fgrid=5,6,7
' OUTPUT: jagged=10,99,30
' OUTPUT: heap=alpha,UPDATED,gamma
' OUTPUT: cow=H,e
' OUTPUT: rebind=100,200

class CustomSeq
	private var items as Int64[]

	function CustomSeq( )
		items = { 10, 20, 30, 40 }
	endfunction

	function size( ) as Int64
		return items.size( )
	endfunction

	operator []( index as Int64 ) as Int64
		return items[index]
	endoperator

	operator []=( index as Int64, value as Int64 )
		items[index] = value
	endoperator
endclass

function Scale( mv as MutableView( of Int64[] ), factor as Int64 )
	for i = 0 to mv.size( )
		mv[i] = mv[i] * factor
	next
endfunction

function FillRow( mv as MutableView( of Int64[,] ), base as Int64 )
	for i = 0 to mv.size( )
		mv[i] = base + i
	next
endfunction

function Main( ) as Int32
	' 1D dynamic array MutableView
	var a = { 1, 2, 3, 4 } as Int64[]
	scope
		var mv = a.mutable_view( 1, 2 )
		Scale( mv, 10 )
	endscope
	std.io.println( "arr={},{},{},{}", a[0], a[1], a[2], a[3] )

	' foreach mutation through MutableView
	scope
		var mv = a.mutable_view( )
		foreach x in mv
			x = x * 2
		next
	endscope
	std.io.println( "foreach={},{},{},{}", a[0], a[1], a[2], a[3] )

	' MutableView of String
	var s = "hello"
	scope
		var smv = s.mutable_view( 1, 2 )
		smv[0] = "A"[0]
	endscope
	std.io.println( "str={}", s )

	' MutableView of fixed array
	var fixed as Int64[const 4]
	fixed[0] = 1
	fixed[1] = 2
	fixed[2] = 3
	fixed[3] = 4
	scope
		var fmv = fixed.mutable_view( 1, 2 )
		fmv[0] = 99
		fmv[1] = 88
	endscope
	std.io.println( "fixed={},{},{},{}", fixed[0], fixed[1], fixed[2], fixed[3] )

	' MutableView of custom class with size(), operator[], operator[]=
	var seq = CustomSeq( )
	scope
		var cmv = seq.mutable_view( 1, 2 )
		cmv[0] = 200
		cmv[1] = 300
	endscope
	std.io.println( "custom={},{},{},{}", seq[0], seq[1], seq[2], seq[3] )

	' 2D dynamic array row views (full row + sub-view of row)
	var grid = Int64[3, 4]
	FillRow( grid.mutable_view( 1 ), 11 )
	scope
		var sub = grid.mutable_view( 2 ).mutable_view( 1, 2 )
		sub[0] = 22
		sub[1] = 23
	endscope
	scope
		var r0 = grid.view( 0 )
		var r1 = grid.view( 1 )
		var r2 = grid.view( 2 )
		std.io.println( "grid2d={},{},{},{},{},{},{},{},{},{}",
		                r0[0], r0[3], r1[0], r1[1], r1[2], r1[3], r2[0], r2[1], r2[2], r2[3] )
	endscope

	' 3D dynamic array row view
	var cube = Int64[2, 2, 3]
	scope
		var row = cube.mutable_view( 1, 0 )
		row[0] = 77
		row[1] = 88
		row[2] = 99
	endscope
	std.io.println( "cube3d={},{},{}", cube[1, 0, 0], cube[1, 0, 1], cube[1, 0, 2] )

	' 2D fixed array row view
	var fgrid as Int64[const 2, 3]
	scope
		var frow = fgrid.mutable_view( 1 )
		frow[0] = 5
		frow[1] = 6
		frow[2] = 7
	endscope
	std.io.println( "fgrid={},{},{}", fgrid[1, 0], fgrid[1, 1], fgrid[1, 2] )

	' Array of arrays (jagged)
	var jagged = { { 1, 2 }, { 10, 20, 30 } } as Int64[][]
	scope
		var jv = jagged[1].mutable_view( 1, 1 )
		jv[0] = 99
	endscope
	std.io.println( "jagged={},{},{}", jagged[1][0], jagged[1][1], jagged[1][2] )

	' MutableView of heap-allocated object elements (String[])
	var words = { "alpha", "long heap string to replace", "gamma" } as String[]
	scope
		var wmv = words.mutable_view( 1, 1 )
		wmv[0] = "UPDATED"
	endscope
	std.io.println( "heap={},{},{}", words[0], words[1], words[2] )

	' Borrowed Char8[] copy-on-write via MutableView
	var units = "hello".code_units( )
	scope
		var umv = units.mutable_view( 0, 2 )
		umv[0] = 72 as Char8
	endscope
	std.io.println( "cow={},{}", String( { units[0] } as Char8[] ), String( { units[1] } as Char8[] ) )

	' Rebinding MutableView to another container of the same type
	var x1 = { 1, 2 } as Int64[]
	var x2 = { 3, 4 } as Int64[]
	scope
		var mv = x1.mutable_view( )
		mv[0] = 100
		mv = x2.mutable_view( )
		mv[0] = 200
	endscope
	std.io.println( "rebind={},{}", x1[0], x2[0] )
	return 0
endfunction
