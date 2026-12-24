' EXPECT: error No OPERATOR matches the arguments of =
' A SWITCH on a class compares with its OPERATOR =, which this one does not have
class Point
	var x = 0
endclass

function Main( args as String[] ) as Int32
	var p as Point
	var q as Point
	switch p
	case q
		return 1
	endswitch
	return 0
endfunction
