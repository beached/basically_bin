' EXPECT: error The FOREACH element v is read-only, as CLASS Range has no OPERATOR []=( index AS Int64, value AS Int64 )
class Range
	function size( ) as Int64
		return 3
	endfunction

	operator []( index as Int64 ) as Int64
		return index
	endoperator
endclass

function Main( args as String[] ) as Int32
	var r as Range
	foreach v in r
		v = 0
	next
	return 0
endfunction
