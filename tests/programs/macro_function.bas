' EXPECT: exit 0
macro adjust( dest as Int32 mutable, by as Int32 )
	dest = dest + by
	by = 0
endmacro

function bump( n as Int32 mutable ) as Int32
	n = n + 1
	return n
endfunction

private macro square( x as Int32 ) as Int32
	var n = x * x
	return n
endmacro

macro twice_square( x as Int32 ) as Int32
	return square( x ) + square( x )
endmacro

macro replace_text( text as String ) as String
	text = text + " changed"
	return text
endmacro

function Main( args as String[] ) as Int32
	var n = Int32( 2 )
	var x = twice_square( bump( n ) )
	adjust( n, x )
	if x <> 18 or n <> 21 then
		return 1
	endif
	var original = "a long string that needs heap storage" + args.size( ) as String
	var changed = replace_text( original )
	if changed <> original + " changed" then
		return 2
	endif
	return 0
endfunction
