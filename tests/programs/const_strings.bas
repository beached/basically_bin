' EXPECT: exit 0
' OUTPUT: inner!
' OUTPUT: abcd
' OUTPUT: ab\éab
' OUTPUT: folded
' OUTPUT: app 1.0
' String CONSTs built from literals, other String CONSTs and +, at the top
' level, in a namespace and in a function
namespace app
	const name = "app"
endnamespace

const joined = "ab" + "cd"
const prefix = "ab"
const mixed = prefix + "\\" + ( "é" + prefix )
const title = app.name + " 1.0"

function Main( ) as Int32
	const local = "inner"
	std.io.println( "{}!", local )
	std.io.println( joined )
	std.io.println( mixed )
	const both = prefix + "x"
	if both = "abx" then
		std.io.println( "folded" )
	endif
	std.io.println( title )
	return 0
endfunction
