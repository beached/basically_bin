' EXPECT: exit 0

unsafe function Main( ) as Int32
	var values = UInt8[2048] align( 128 )
	if std.sys.address( std.sys.handle_of( values ) ) % 128 <> 0 then
		return 1
	endif
	values[0] = 42 as UInt8
	values.resize( 8192 )
	if std.sys.address( std.sys.handle_of( values ) ) % 128 <> 0 or values[0] <> 42 then
		return 2
	endif

	var copied = values
	if std.sys.address( std.sys.handle_of( copied ) ) % 128 <> 0 or copied[0] <> 42 then
		return 3
	endif
	copied.reserve( 16384 )
	if std.sys.address( std.sys.handle_of( copied ) ) % 128 <> 0 then
		return 4
	endif

	var empty = UInt8[0] align( 256 )
	var from_empty = empty
	from_empty.resize( 1 )
	if std.sys.address( std.sys.handle_of( from_empty ) ) % 256 <> 0 then
		return 5
	endif

	var shaped = UInt8[2, 3] align( 512 )
	shaped[1, 2] = 43 as UInt8
	shaped.resize( 3, 4 )
	if std.sys.address( std.sys.handle_of( shaped ) ) % 512 <> 0 or shaped[1, 2] <> 43 then
		return 6
	endif

	var units = Char8[128] align( 128 )
	units.resize( 513 )
	var address = std.sys.handle_of( units )
	var tail = std.sys.offset( address, units.size( ) )
	if std.sys.address( address ) % 128 <> 0 or std.sys.view( UInt8, tail, 1 )[0] <> 0 then
		return 7
	endif

	var ordinary = UInt8[2048] align( 16 )
	ordinary[0] = 44 as UInt8
	ordinary.resize( 8192 )
	if std.sys.address( std.sys.handle_of( ordinary ) ) % 16 <> 0 or ordinary[0] <> 44 then
		return 8
	endif
	return 0
endfunction
