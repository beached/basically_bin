' EXPECT: exit 0
' OUTPUT: inside 2 1
' OUTPUT: inside 51
' OUTPUT: outside 1 0
' OUTPUT: 9 1
' OUTPUT: 1 8 7
' OUTPUT: 1 2 3
' What a TRY, CATCH or FINALLY changes counts as a change: a read-only
' parameter is then a copy, and so are the elements of a literal
class Counter
	var n = 1
	var items as Int64[]

	function add( )
		try
			n = n + 1
			items.append( 5 )
		catch
			n = 100
		endtry
	endfunction
endclass

function Look( c as Counter )
	c.add( )
	std.io.println( "inside {} {}", c.n, c.items.size( ) )
endfunction

function Direct( c as Counter )
	try
		c.n = 50
	finally
		c.n = c.n + 1
	endtry
	std.io.println( "inside {}", c.n )
endfunction

function Main( ) as Int32
	var c as Counter
	Look( c )
	Direct( c )
	std.io.println( "outside {} {}", c.n, c.items.size( ) )

	var a = { 1, 2, 3 } as Int64[]
	var b = a
	try
		a[0] = 9
	catch
		a[1] = 9
	endtry
	std.io.println( "{} {}", a[0], b[0] )

	var d = { 1, 2, 3 } as Int64[]
	b = d
	try
		throw "no"
	catch
		d[1] = 8
	finally
		d[2] = 7
	endtry
	std.io.println( "{} {} {}", d[0], d[1], d[2] )
	std.io.println( "{} {} {}", b[0], b[1], b[2] )
	return 0
endfunction
