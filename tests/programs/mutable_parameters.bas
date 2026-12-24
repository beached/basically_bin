' EXPECT: exit 0
' A MUTABLE parameter refers to the argument; other parameters are copies
function Bump( value as Int32 mutable, by as Int32 )
	value = value + by
	by = 0
endfunction

function Exchange( a mutable, b mutable )
	var t = a
	a = b
	b = t
endfunction

function Twice( value as Int32 mutable )
	' Passing a MUTABLE parameter on refers to the original argument
	Bump( value, value )
endfunction

function Main( ) as Int32
	var n = Int32( 1 )
	var by = Int32( 4 )
	Bump( n, by )
	if n <> 5 or by <> 4 then
		return 1
	endif
	Twice( n )
	if n <> 10 then
		return 2
	endif
	var x = 1.5
	var y = 2.5
	Exchange( x, y )
	if x <> 2.5 or y <> 1.5 then
		return 3
	endif
	return 0
endfunction
