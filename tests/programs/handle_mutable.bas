' EXPECT: exit 0
' A MUTABLE Handle is a void ** that C sets
declare function posix_memalign lib "c" ( memory as Handle mutable, alignment as UInt64, size as UInt64 ) as Int32
declare function free lib "c" ( memory as Handle )

unsafe function Allocates( ) as Boolean
	var memory as Handle
	if not is_null( memory ) then
		return false
	endif
	if posix_memalign( memory, 64, 256 ) <> 0 or is_null( memory ) then
		return false
	endif
	free( memory )
	return true
endfunction

function Main( ) as Int32
	if not Allocates( ) then
		return 1
	endif
	return 0
endfunction
