' EXPECT: exit 1
' OUTPUT: before
' OUTPUT: destroyed
' An error that escapes Main ends the program with exit code 1, after the
' destructors run.  It prints the error's type and message( ) to standard error
class Tracked
	function ~Tracked( )
		std.io.println( "destroyed" )
	endfunction
endclass

function Fail( )
	throw ErrorType( "it went wrong" )
endfunction

function Main( ) as Int32
	var t as Tracked
	_ = t
	std.io.println( "before" )
	Fail( )
	std.io.println( "never" )
	return 0
endfunction
