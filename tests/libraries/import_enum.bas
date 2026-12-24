' EXPECT: exit 0
' OUTPUT: green 5 true
import hues

function Main( ) as Int32
	var hue = hues.Mix( )
	std.io.println( "{} {} {}", hue, hue as Int32, hue = hues.Hue.green )
	return 0
endfunction
