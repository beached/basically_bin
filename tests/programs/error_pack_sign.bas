' EXPECT: error Argument 2 of Sum
' A pack's arguments widen to its type, but never change sign implicitly
function Sum( ...values as Int64 ) as Int64
	var total = 0
	foreach value in values
		total = total + value
	next
	return total
endfunction

function Main( args as String[] ) as Int32
	var small = 3 as UInt8
	return Sum( 1, small ) as Int32
endfunction
