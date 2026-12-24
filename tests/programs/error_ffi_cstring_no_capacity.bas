' EXPECT: error DECLARE FUNCTION gethostname: the MUTABLE CString name needs CAPACITY and the parameter with the number of units C can write
declare function gethostname lib "c" ( name as CString mutable, size as UInt64 ) as Int32

function Main( args as String[] ) as Int32
	return 0
endfunction
