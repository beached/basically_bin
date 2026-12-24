' EXPECT: error DECLARE FUNCTION gettimeofday: the parameter time is a TimeVal, which cannot be passed to a LIB function.  CLASS TimeVal needs LAYOUT C to have the memory of a C struct
class TimeVal
	var seconds = 0
	var microseconds = 0
endclass

declare function gettimeofday lib "c" ( time as TimeVal mutable, zone as Handle ) as Int32

function Main( args as String[] ) as Int32
	return 0
endfunction
