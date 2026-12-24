' EXPECT: exit 0
' An ALIAS in a MACRO method is the method's own, and not its class's
namespace shapes
	class Thing
		var v = 5 as Int32
	endclass

	class Foo
		macro f( ) as Int32
			alias Thing = Int32
			return 1
		endmacro

		public unsafe macro h( ) as Int32
			alias Thing = Int32
			return 2
		endmacro

		function g( ) as Int32
			var t = Thing( )
			return t.v
		endfunction
	endclass
endnamespace

unsafe function Main( ) as Int32
	var x as shapes.Foo
	return x.f( ) + x.g( ) + x.h( ) - 8
endfunction
