' EXPECT: exit 0
' Char8 is a UTF-8 code unit and CodePoint a Unicode scalar value.  They
' compare with their own type and convert with AS, but have no arithmetic
function IsAsciiDigit( c as Char8 ) as Boolean
	return c >= 48 as Char8 and c <= 57 as Char8
endfunction

function Main( ) as Int32
	var a = 97 as Char8
	var z as Char8
	if z <> 0 as Char8 or not ( z < a ) then
		return 1
	endif
	' Char8 compares unsigned: a continuation unit is above any ASCII one
	var continuation = 128 as Char8
	if continuation < a or ( continuation as UInt8 ) <> 128 then
		return 2
	endif
	if not IsAsciiDigit( 55 as Char8 ) or IsAsciiDigit( a ) then
		return 3
	endif
	var units = Char8[3]( a )
	units[1] = ( ( a as Int32 ) + 1 ) as Char8
	if units[1] <> 98 as Char8 or ( a <=> units[1] ) <> -1 then
		return 4
	endif
	var cp = &H1F600 as CodePoint
	if ( cp as UInt32 ) <> &H1F600 or cp <= &HFFFF as CodePoint then
		return 5
	endif
	' Byte has the same bits as the other 8 bit types
	var b = continuation as Byte
	if ( b as Int8 ) <> -128 or ( b as Char8 ) <> continuation then
		return 6
	endif
	return 0
endfunction
