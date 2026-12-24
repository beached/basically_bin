' EXPECT: exit 0

class Pair
	var value as Int64
	var tag as UInt8
endclass

function LocalAlignment( of T )( _ as T ) as Int64
	var local as T align( std.refl.alignof( T ) * 4 )
	const actual = std.refl.alignof( local )
	return actual
endfunction

function BufferAlignment( bytes as UInt8[] ) as Int64
	return std.refl.alignof( bytes )
endfunction

function Main( ) as Int32
	const byte_alignment = std.refl.alignof( UInt8 )
	const element_alignment = std.refl.alignof( UInt8[] )
	if byte_alignment <> 1 or element_alignment <> 1 or std.refl.alignof( Pair ) <> std.refl.alignof( Int64 ) then
		return 1
	endif
	if LocalAlignment( 0 as UInt8 ) <> 4 then
		return 2
	endif
	var storage = UInt8[0] align( 128 )
	if std.refl.alignof( storage ) <> 128 then
		return 3
	endif
	storage.resize( 64 )
	if BufferAlignment( storage ) <> 128 or std.refl.alignof( storage.slice( 1 ) ) <> 1 then
		return 4
	endif
	storage = UInt8[16] align( 128 )
	if std.refl.alignof( storage ) <> 128 then
		return 5
	endif
	return 0
endfunction
