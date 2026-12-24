' EXPECT: exit 0
' OUTPUT: truetruefalsefalsefalsetrue
' OUTPUT: truefalse
' OUTPUT: falsetrue
' What can be given to another thread
class Res
	private var h as Handle
	var id = 0 as Int32

	unsafe function Res( n as Int32 )
		id = n
	endfunction

	function ~Res( )
		if id > 0 then
			std.io.println( "free {}", id )
		endif
	endfunction
endclass

class Shared
	private var h as Handle

	unsafe function Shared( )
	endfunction

	unsafe function Shared( _ as Shared )
	endfunction
endclass

class Has
	var s as Shared[]
endclass

function Main( ) as Int32
	var r = Res( 0 )
	var s = Shared( )
	var a = function( ) as Int32
		return r.id
	endfunction
	var b = function( )
		var x = s
		_ = x
	endfunction
	std.io.println( "{}{}{}{}{}{}", std.refl.sendable( String ), std.refl.sendable( Res ), std.refl.sendable( Shared ), std.refl.sendable( Has ), std.refl.sendable( Handle ), std.refl.sendable( Optional( of Res )[] ) )
	std.io.println( "{}{}", std.refl.sendable( std.refl.typeof( a ) ), std.refl.sendable( std.refl.typeof( b ) ) )
	std.io.println( "{}{}", std.refl.copyable( std.refl.typeof( a ) ), std.refl.copyable( std.refl.typeof( b ) ) )
	return 0
endfunction
