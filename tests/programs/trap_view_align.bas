' EXPECT: trap
' A function takes the elements it is given to be aligned
declare function calloc lib "c" ( count as UInt64, size as UInt64 ) as Handle

function First( values as Float64[] ) as Float64
	return values[0]
endfunction

unsafe function Main( ) as Int32
	var memory = std.sys.offset( calloc( 1, 32 ), 3 )
	std.sys.store( memory, 1.5 )
	' Neither of these needs it
	var copy = std.sys.view( Float64, memory, 1 )
	if copy[0] <> 1.5 or std.sys.view( Float64, memory, 1 )[0] <> 1.5 then
		return 0
	endif
	return First( std.sys.view( Float64, memory, 1 ) ) as Int32
endfunction
