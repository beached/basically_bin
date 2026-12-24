' EXPECT: exit 0

declare function FillByte lib "c" alias "memset" ( value as UInt8 mutable, byte as Int32, count as UInt64 ) as Handle

class Scratch( of Alignment as Int64 const )
	unsafe function make( of T )( value as T ) as T[const 4]
		var items as T[const 4] align( Alignment )
		if std.sys.address( std.sys.handle_of( items ) ) % Alignment <> 0 then
			throw 1
		endif
		items[0] = value
		return items
	endfunction
endclass

class Empty
endclass

unsafe function Main( ) as Int32
	var foo as UInt8 align( 8 )
	var address = FillByte( foo, 42 as Int32, 1 as UInt64 )
	if std.sys.address( address ) % 8 <> 0 or foo <> 42 then
		return 1
	endif
	var scratch as UInt8[const 64] align( 64 )
	if std.sys.address( std.sys.handle_of( scratch ) ) % 64 <> 0 then
		return 2
	endif
	var workspace as Scratch( of 128 )
	var items = workspace.make( 43 as UInt8 )
	if items[0] <> 43 then
		return 3
	endif
	var empty as Empty align( 64 )
	_ = empty
	var no_capture = function( ) 44
	if no_capture( ) <> 44 then
		return 4
	endif
	return 0
endfunction
