' EXPECT: exit 0
' Take moves a value out, leaving the default value, and Swap exchanges two
class Bag
	var items = { 1, 2, 3 }

	function Empty( ) as Int64[]
		return take( items )
	endfunction
endclass

function Main( ) as Int32
	var bag as Bag
	var got = bag.Empty( )
	if got.size( ) <> 3 or bag.items.size( ) <> 0 then
		return 1
	endif
	var words = { "a", "b" }
	var first = take( words[0] )
	if first <> "a" or words[0] <> "" or words[1] <> "b" then
		return 2
	endif
	var x = "x"
	var y = "y"
	swap( x, y )
	var n = 5
	var m = 7
	swap( n, m )
	if x <> "y" or y <> "x" or n <> 7 or m <> 5 then
		return 3
	endif
	return 0
endfunction
