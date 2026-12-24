' EXPECT: error There is no FUNCTION Write taking 3 arguments
' A LENGTH parameter is filled in, so a caller cannot pass it
declare function Write lib "c" alias "write" ( fd as Int32, text as CString length count, count as UInt64 ) as Int64

unsafe function Main( args as String[] ) as Int32
	Write( 1, "text", 4 )
	return 0
endfunction
