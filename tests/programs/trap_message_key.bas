' EXPECT: trap
' MESSAGE: trap_message_key.bas:9: no such key in std.HashMap( of String, Int64 ).operator []
' A key that a map does not have
import std.hash_map

function Main( ) as Int32
	var ages as std.HashMap( of String, Int64 )
	ages["Ann"] = 41
	std.io.println( ages["Bob"] )
	return 0
endfunction
