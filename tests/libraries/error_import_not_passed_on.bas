' EXPECT: error maths is a library that this file does not import
import shapes

function Main( args as String[] ) as Int32
	std.io.println( shapes.area( maths.pi ) )
	return 0
endfunction
