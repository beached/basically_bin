' EXPECT: exit 0
' OUTPUT: written by C
' OUTPUT: value|a�b|copy|
' OUTPUT: hello|hello|xxxx
' Text to and from C.  A CString result is copied into a String, then given
' to its FREE function, and a null one is no text.  A LENGTH parameter is
' filled in from its array or CString, so callers do not pass it.  A MUTABLE
' CString gets new units of its CAPACITY for C to write into, which are then
' decoded into the String
declare function setenv lib "c" ( name as CString, value as CString, overwrite as Int32 ) as Int32
declare function getenv lib "c" ( name as CString ) as CString
declare function Duplicate lib "c" alias "strdup" ( text as CString ) as CString free free
declare function DuplicateUnits lib "c" alias "strdup" ( units as Char8[] ) as CString free free
declare function free lib "c" ( memory as Handle )
declare function Write lib "c" alias "write" ( fd as Int32, text as CString length count, count as UInt64 ) as Int64
declare function Fill lib "c" alias "memset" ( units as Char8[] mutable length count, value as Int32, count as UInt64 ) as Handle
declare function Copy lib "c" alias "strncpy" ( into as CString mutable capacity size, text as CString, size as UInt64 ) as Handle

unsafe function Main( ) as Int32
	if Write( 1, "written by C\n" ) <> 13 then
		return 1
	endif
	if setenv( "BASICALLY_FFI_TEST", "value", 1 ) <> 0 then
		return 2
	endif
	var units as Char8[]
	units.append( 97 as Char8 )
	units.append( 255 as Char8 )
	units.append( 98 as Char8 )
	var unset = getenv( "BASICALLY_FFI_UNSET" )
	std.io.println( "{}|{}|{}|{}", getenv( "BASICALLY_FFI_TEST" ), DuplicateUnits( units ), Duplicate( "copy" ), unset )
	var out = "old"
	_ = Copy( out, "hello", 10 )
	' Only as many units as the capacity, with no 0 after them
	var short = ""
	_ = Copy( short, "hello world", 5 )
	var filled as Char8[]
	filled.resize( 4 )
	_ = Fill( filled, 120 )
	std.io.println( "{}|{}|{}", out, short, String( filled ) )
	return 0
endfunction
