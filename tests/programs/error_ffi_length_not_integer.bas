' EXPECT: error DECLARE FUNCTION write: the LENGTH parameter count must be an integer
declare function write lib "c" ( fd as Int32, text as CString length count, count as Float64 ) as Int64

function Main( args as String[] ) as Int32
	return 0
endfunction
