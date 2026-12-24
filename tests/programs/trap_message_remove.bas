' EXPECT: trap
' MESSAGE: trap_message_remove.bas:7: remove of 2 from 2 out of range for size 3 in Main
' More elements than there are
function Main( ) as Int32
	var values = { 1, 2, 3 }
	var i = 2
	values.remove( i, 2 )
	return 0
endfunction
