' EXPECT: error cannot recursively invoke
function First( x as Int64 ) as Boolean
	Pre( Second( x ) )
	return x > 0
endfunction

function Second( x as Int64 ) as Boolean
	Pre( First( x ) )
	return x > 0
endfunction

function Main( args as String[] ) as Int32
	if First( 1 ) then
		return 0
	endif
	return 1
endfunction
