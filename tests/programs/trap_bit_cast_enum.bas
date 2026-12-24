' EXPECT: trap
' MESSAGE: number is not a value of the enum in std.bit_cast
enum Level as UInt8
	Low
	High
endenum

function Main( ) as Int32
	var n = { 0 as UInt8, 9 as UInt8 } as UInt8[const 2]
	var levels = std.bit_cast( Level[const 2], n )
	std.io.println( levels[1] )
	return 0
endfunction
