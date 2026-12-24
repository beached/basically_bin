' EXPECT: error The default constructor of CLASS Widget can throw String, but it is not supported yet, as arrays and member variables make objects with it
class Widget
	function Widget( )
		throw "no"
	endfunction
endclass

function Main( args as String[] ) as Int32
	var w as Widget
	return 0
endfunction
