' EXPECT: trap
' MESSAGE: name cannot be empty
function Greet( name as String ) as String
	Pre( name <> "", "name cannot be empty" )
	return "hi " + name
endfunction

function Main( ) as Int32
	var s = Greet( "" )
	return s.size( ) as Int32
endfunction
