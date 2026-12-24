' EXPECT: exit 0
' OUTPUT: one
' OUTPUT: one
' OUTPUT: caught 7 2
' OUTPUT: released
class Guard
	function ~Guard( )
		std.io.println( "released" )
	endfunction
endclass

function one( ) as Int64
	std.io.println( "one" )
	return 1
endfunction

function hold( _ as Int64 const, _ as Int64 const, _ as Int64, _ as Int64 ) as Int64
	return 7
endfunction

function Main( )
	_ = one( )
	var unused = one( )
	_ = unused
	var values = {1, 2, 3}
	var total = 0
	for _ = 1 to 3
		total = total + 1
	next
	foreach _ in values
	next
	var guard = Guard( )
	_ = guard
	try
		throw "x"
	catch( _ as String )
		std.io.println( "caught {} {}", hold( 1, 2, 3, 4 ), total )
	endtry
endfunction
