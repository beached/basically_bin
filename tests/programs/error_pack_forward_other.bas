' EXPECT: error ...values passes on a pack, but values is not the pack of this function
' Only a function's own pack can be passed on
function Sum( values as Int64[] ) as Int64
	return Total( ...values )
endfunction

function Total( ...values as Int64 ) as Int64
	return values.size( )
endfunction

function Main( args as String[] ) as Int32
	return Sum( { 1, 2 } ) as Int32
endfunction
