' EXPECT: exit 0
' OUTPUT: 5
' OUTPUT: 7
' LIB functions and layout c classes in a namespace.  The C function keeps its
' own name, not the namespaced one
namespace clib
	declare function abs lib "c" ( value as Int32 ) as Int32
	declare function Absolute lib "c" alias "labs" ( value as Int64 ) as Int64
	class TimeVal layout c
		var seconds as Int64
		var micros as Int64
	endclass

	declare function gettimeofday lib "c" ( tv as clib.TimeVal mutable, tz as Handle ) as Int32
endnamespace

unsafe function Now( ) as Int64
	var tv as clib.TimeVal
	var tz as Handle
	_ = clib.gettimeofday( tv, tz )
	return tv.seconds
endfunction

unsafe function Main( ) as Int32
	std.io.println( clib.abs( -5 ) as String )
	std.io.println( clib.Absolute( -7 ) as String )
	if Now( ) < 1000000 then
		return 1
	endif
	return 0
endfunction
