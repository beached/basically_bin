' EXPECT: error FOREACH over CLASS Bag needs FUNCTION size( ) AS Int64 and OPERATOR []( index AS Int64 )
class Bag
	operator []( index as Int64 ) as Int64
		return index
	endoperator
endclass

function Main( args as String[] ) as Int32
	var b as Bag
	foreach v in b
	next
	return 0
endfunction
