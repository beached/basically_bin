' EXPECT: exit 0
' OUTPUT: 5 3 8 4
' OUTPUT: 5 12 0
' OUTPUT: 6 0
' OUTPUT: three other other
' OUTPUT: 200 -7 44
' An integer constant AS another integer type is a constant too, as is a CONST
' parameter: a fixed array's size, and what an IF decides when compiling
const width = 5 as Int64
const small = 3 as Int8
const letter = 200 as UInt8

class Grid
	var cells as Int64[const width]
	var sums as Int64[const small, 1]
endclass

function Buffer( size as Int64 const ) as Int64
	if std.refl.can_evaluate( size ) then
		var values as Int64[const size]
		var twice as Int64[const size * 2, 1]
		values.fill( 1 )
		return values.size( ) + twice.size( ) - size * 2
	endif
	return 0
endfunction

' Another integer type
function Narrow( size as Int32 const ) as Int64
	if std.refl.can_evaluate( size ) then
		var values as Int64[const size * 2]
		return values.size( )
	endif
	return 0
endfunction

class Maker
	function Buffer( size as Int64 const ) as Int64
		if std.refl.can_evaluate( size ) then
			var values as Int64[const size, 3]
			return values.size( )
		endif
		return 0
	endfunction
endclass

function Which( n as Int64 const ) as String
	if n = 3 then
		return "three"
	endif
	return "other"
endfunction

function Main( ) as Int32
	var g as Grid
	var both as Int64[const width + small]
	var inline as Int64[const 4 as Int64]
	std.io.println( "{} {} {} {}", g.cells.size( ), g.sums.size( ), both.size( ), inline.size( ) )
	var m as Maker
	var n = 5
	std.io.println( "{} {} {}", Buffer( 5 ), m.Buffer( 4 ), Buffer( n ) )
	std.io.println( "{} {}", Narrow( 3 ), Narrow( n as Int32 ) )
	std.io.println( "{} {} {}", Which( 3 ), Which( 4 ), Which( n ) )
	const negative = -7 as Int8
	const wrapped = letter.add_wrapped( 100 )
	std.io.println( "{} {} {}", letter, negative, wrapped )
	return 0
endfunction
