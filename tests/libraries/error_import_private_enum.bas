' EXPECT: error hues.Hidden is PRIVATE to library hues
import hues

function Main( args as String[] ) as Int32
	var hidden = hues.Hidden.secret
	return 0
endfunction
