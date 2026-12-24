' EXPECT: trap
' MESSAGE: trap_message_convert.bas:9: value does not fit UInt8 in Shape.narrow
' In a member function

class Shape
	var size = 300

	function narrow( ) as UInt8
		return size as UInt8
	endfunction
endclass

function Main( ) as Int32
	var shape as Shape
	std.io.println( shape.narrow( ) )
	return 0
endfunction
