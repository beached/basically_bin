' EXPECT: exit 42
' Twice is generic: one copy is made for Int8 and one for Int64
function Twice( value )
	return value + value
endfunction

function Main( ) as Int32
	var small = Twice( Int8( 10 ) )
	var big = Twice( 11 )
	return ( small + big ) as Int32
endfunction
