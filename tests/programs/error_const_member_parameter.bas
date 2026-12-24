' EXPECT: error 7 is odd
' std.compile_error in a member function's version for a CONST parameter
class Halver
	function Half( n as Int64 const ) as Int64
		if std.refl.can_evaluate( n ) then
			const checked = Check( n )
		endif
		return n / 2
	endfunction
endclass

function Check( n as Int64 ) as Boolean
	if n % 2 <> 0 then
		std.compile_error( n as String + " is odd" )
	endif
	return true
endfunction

function Main( args as String[] ) as Int32
	var h as Halver
	return ( h.Half( 8 ) + h.Half( 7 ) ) as Int32
endfunction
