' EXPECT: exit 0
' OUTPUT: a true
' OUTPUT: ccc3 3
' OUTPUT: bb3 0
' OUTPUT: kept 0
class Counter
	private var items = { "bb", "a", "ccc" } as String[]
	private var compares = 0

	' The array is used, and another member changed
	function sorted( ) as String[]
		var n = 0
		items.sort( function( x, y )
			n = n + 1
			return x.size( ) < y.size( )
		endfunction )
		each( function( v ) n = n + v.size( ) )
		compares = compares + n
		return items
	endfunction

	function count( ) as Int64
		return compares
	endfunction

	function each( of F )( work as F )
		foreach i in items
			work( i )
		next
	endfunction

	function size( ) as Int64
		return items.size( )
	endfunction
endclass

function Main( ) as Int32
	var c as Counter
	var other as Counter
	var texts as String[]
	std.io.println( "{} {}", c.sorted( )[0], c.count( ) > 0 )
	' Reading the object, and changing others
	c.each( function( v )
		texts.append( v + c.size( ) as String )
		other = Counter( )
	endfunction )
	std.io.println( "{} {}", texts[2], other.size( ) )
	' A read-only argument is a copy
	var f = function( v as String )
		texts.clear( )
		std.io.println( "{} {}", v, texts.size( ) )
	endfunction
	f( texts[1] )
	' So is one that a lambda in an array changes
	texts.append( "kept" )
	var works = { f }
	works[0]( texts[0] )
	return 0
endfunction
