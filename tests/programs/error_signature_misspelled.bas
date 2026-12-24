' EXPECT: error Unknown type Strin
class Point
	var x = 1
endclass

function Name( T as Type const ) as Strin
	return "a"
endfunction

function Name( x ) as String
	return "b"
endfunction

function Main( args as String[] ) as Int32
	std.io.println( Name( Point ) )
	return 0
endfunction
