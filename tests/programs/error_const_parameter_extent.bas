' EXPECT: error The size of a fixed array must be at least 1, not 0
' A CONST parameter's value is checked as a fixed array's size
function Buffer( size as Int64 const ) as Int64
	if std.refl.can_evaluate( size ) then
		var values as Int64[const size]
		return values.size( )
	endif
	return 0
endfunction

function Main( args as String[] ) as Int32
	return ( Buffer( 2 ) + Buffer( 0 ) ) as Int32
endfunction
