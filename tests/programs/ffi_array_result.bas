' EXPECT: exit 0
' A LIB function's array result is copied out of C memory, then given to its
' FREE function.  CopyFromHandle copies from a Handle in the same way
declare function strndup lib "c" ( text as CString, count as UInt64 ) as Char8[] length count free free
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Int32[] length count free free
declare function CAllocate lib "c" alias "calloc" ( count as UInt64, size as UInt64 ) as Handle
declare function strdup lib "c" ( text as CString ) as Handle
declare function strlen lib "c" ( text as Handle ) as UInt64
declare function memset lib "c" ( memory as Handle, value as Int32, count as UInt64 ) as Handle
declare function free lib "c" ( memory as Handle )

unsafe function Results( ) as Int32
	var units = strndup( "hello", 3 )
	if String( units ) <> "hel" or units.size( ) <> 3 then
		return 1
	endif
	' It ends in a 0, as every Char8[] does
	units.append( 33 as Char8 )
	if String( units ) <> "hel!" then
		return 2
	endif
	var zeros = calloc( 4, 4 )
	if zeros.size( ) <> 4 or zeros[3] <> 0 then
		return 3
	endif
	var none = calloc( 0, 4 )
	if none.size( ) <> 0 then
		return 4
	endif
	return 0
endfunction

unsafe function Copies( ) as Int32
	var memory = CAllocate( 4, 4 )
	_ = memset( memory, 1, 16 )
	var ints as Int32[]
	copy_from_handle( memory, 4, ints )
	free( memory )
	if ints.size( ) <> 4 or ints[0] <> 16843009 or ints[3] <> 16843009 then
		return 5
	endif
	var text = strdup( "café" )
	var units = { 120 as Char8 }
	copy_from_handle( text, strlen( text ) as Int64, units )
	free( text )
	if String( units ) <> "café" then
		return 6
	endif
	var empty as Handle
	copy_from_handle( empty, 0, units )
	if units.size( ) <> 0 then
		return 7
	endif
	return 0
endfunction

function Main( ) as Int32
	var result = Results( )
	if result <> 0 then
		return result
	endif
	return Copies( )
endfunction
