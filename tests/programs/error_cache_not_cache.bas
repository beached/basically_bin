' EXPECT: error The FOREACH element n is read-only, as CLASS Shelf has no OPERATOR []=( index AS Int64, value AS Numbers )
' Changing a member that is not a CACHE VAR changes the object, so a read-only
' element cannot call the function
class Numbers
	private var total = Int64( 0 )

	function Total( ) as Int64
		total = 1
		return total
	endfunction
endclass

class Shelf
	var stored as Numbers

	function size( ) as Int64
		return 1
	endfunction

	operator []( index as Int64 ) as Numbers
		return stored
	endoperator
endclass

function Main( args as String[] ) as Int32
	var shelf as Shelf
	foreach n in shelf
		var t = n.Total( )
	next
	return 0
endfunction
