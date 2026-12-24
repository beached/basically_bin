' EXPECT: exit 44
function Add( a as Int64, b as Int64 ) as Int64
	return a + b
endfunction

function Main( ) as Int32
	var a = Int8( 4 )
	var b = Int32( 30 )
	var c = a + b
	return Add( c, Int16( 10 ) ) as Int32
endfunction
