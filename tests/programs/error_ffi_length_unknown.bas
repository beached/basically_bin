' EXPECT: error DECLARE FUNCTION write: there is no parameter size to be the LENGTH of text
declare function write lib "c" ( fd as Int32, text as CString length size, count as UInt64 ) as Int64

function Main( args as String[] ) as Int32
	return 0
endfunction
