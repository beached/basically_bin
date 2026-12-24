' EXPECT: exit 0
' Arithmetic on literals that has a value is a constant
const seven = -7 * -1
const lowest = -9223372036854775807 - 1
const infinite = 1.0 / 0.0
const small = (100 + 27) as Int8

function Main( ) as Int32
	const half = (seven + 1) / 2
	var cells as Int64[const half]
	if cells.size( ) <> 4 or lowest <> Int64.Min or small <> 127 then
		return 1
	endif
	if infinite < 1.0e300 then
		return 2
	endif
	return 0
endfunction
