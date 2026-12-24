' EXPECT: exit 0
' OUTPUT: ~2 ~1 ~1 
' OUTPUT: 54
' OUTPUT: 443
' OUTPUT: 3232
' OUTPUT: 23
' OUTPUT: 4
' OUTPUT: Int32[][][] String[const 2][][] truetrue
' OUTPUT: 4
' OUTPUT: thrown
' Arrays of arrays of objects, recursive classes, constants and rows of the same array
class Owner( of T )
	var item as T

	function Owner( v as T )
		item = v
	endfunction

	function ~Owner( )
		std.io.print( "~{} ", item )
	endfunction
endclass

class Tree
	var children as Tree[][]
	var n = 0

	function Count( ) as Int64
		var total = 1
		foreach level in children
			foreach c in level
				total = total + c.Count( )
			next
		next
		return total
	endfunction
endclass

class Both
	var a as Int32[][]
	var b as String[const 2][]
endclass

function Evens( n as Int64 ) as Int64[][]
	var result as Int64[][]
	for i = 0 to n
		var row as Int64[]
		for j = 0 to i
			row.append( j * 2 )
		next
		result.append( row )
	next
	return result
endfunction

const evens = Evens( 4 )

function Change( row as Int64[] mutable, all as Int64[][] ) as Int64
	row.append( 100 )
	return all[1].size( )
endfunction

function Tail( rows as Int64[][] ) as Int64[]
	return rows[rows.size( ) - 1]
endfunction

function Main( ) as Int32
	if true then
		var x as Owner( of Int64 )[][]
		x.append( { Owner( of Int64 )( 1 ) } )
		x.append( x[0] )
		x.append( { } )
		x[2].append( Owner( of Int64 )( 2 ) )
	endif
	std.io.println( "" )
	var t = Tree( )
	t.children = { { Tree( ), Tree( ) }, { }, { Tree( ) } }
	t.children[0][1].children = { { Tree( ) } }
	var u = t
	u.children[2].clear( )
	std.io.println( "{}{}", t.Count( ), u.Count( ) )
	std.io.println( "{}{}{}", evens.size( ), evens[3][2], Tail( evens ).size( ) )
	' Rows of the same array
	var a = evens as Int64[][]
	a[0] = a[3]
	a[1].append_all( a[1] )
	a.append( a[2] )
	a[2].append( a[2][1] )
	std.io.println( "{}{}{}{}", a[0].size( ), a[1].size( ), a[2].size( ), a[4].size( ) )
	std.io.println( "{}{}", Change( a[1], a ), a[1].size( ) )
	foreach row in a
		row.append( 1 )
	next
	std.io.println( a[0].size( ) as String )
	foreach m in std.refl.members( Both )
		var v as std.refl.typeof( m )[]
		std.io.print( "{} ", std.refl.typename( std.refl.typeof( v ) ) )
	next
	std.io.println( "{}{}", std.refl.sendable( Both[] ), std.refl.copyable( Int32[][] ) )
	var k = 3
	var fs = { { function( ) k + 1 } }
	std.io.println( fs[0][0]( ) as String )
	try
		throw { { "thrown" } }
	catch( e as String[][] )
		std.io.println( e[0][0] )
	endtry
	return 0
endfunction
