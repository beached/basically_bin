' EXPECT: exit 0
private macro square( x as Int32 ) as Int32
	return x * x
endmacro

function apply( f, x as Int32 ) as Int32
	return f( x )
endfunction

function Main( ) as Int32
	var offset = Int32( 1 )
	var shifted = macro( x as Int32 ) square( x ) + offset
	var first = shifted( 3 )
	offset = 2
	var second = apply( shifted, 4 )
	var add = macro( x, y )
		return x + y
	endmacro
	return add( first, second ) - 28
endfunction
