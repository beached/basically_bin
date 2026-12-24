' EXPECT: exit 0
' OUTPUT: 2.0 inner 5
' In its namespace, a name does not need it.  The innermost one is used
namespace geometry
	class Point
		var x = 0.0
	endclass

	function origin( ) as Point
		var p as Point
		p.x = 2.0
		return p
	endfunction

	function name( ) as String
		return "outer"
	endfunction

	namespace flat
		function name( ) as String
			return "inner"
		endfunction

		function text( ) as String
			return std.format( "{} {} {}", origin( ).x, name( ), global( ) )
		endfunction
	endnamespace
endnamespace

function global( ) as Int64
	return 5
endfunction

function Main( ) as Int32
	std.io.println( geometry.flat.text( ) )
	return 0
endfunction
