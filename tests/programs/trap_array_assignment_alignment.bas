' EXPECT: trap
' MESSAGE: Cannot assign an array buffer with a different alignment
function MakeBytes( ) as Byte[]
	return Byte[64] align( 256 )
endfunction

function Main( ) as Int32
	var bytes = Byte[64] align( 128 )
	bytes = MakeBytes( )
	return 0
endfunction
