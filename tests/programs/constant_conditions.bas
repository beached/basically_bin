' EXPECT: exit 0
' OUTPUT: x86_64 linux
' OUTPUT: this target
' OUTPUT: 64-bit Linux
' OUTPUT: debug off
' OUTPUT: 8 bytes
' OUTPUT: x86_64!
' An IF or SWITCH on constants is decided when compiling.  Both branches are
' checked, and only the one taken is generated.  The test runs on x86-64 Linux
const debug = false
const word_size = 8
const name = "x86_64"

function Describe( ) as String
	switch std.target.os
	case "linux"
		return "64-bit Linux"
	case "macos"
		return "macOS"
	default
		return "another system"
	endswitch
endfunction

function Main( ) as Int32
	std.io.println( "{} {}", std.target.arch, std.target.os )
	if std.target.arch = "x86_64" and std.target.os = "linux" then
		std.io.println( "this target" )
	elseif std.target.arch = "aarch64" then
		std.io.println( "AArch64" )
	else
		std.io.println( "another target" )
	endif
	std.io.println( Describe( ) )
	if debug then
		std.io.println( "debug on" )
	else
		std.io.println( "debug off" )
	endif
	switch word_size
	case 4
		std.io.println( "4 bytes" )
	case 8 to 16
		std.io.println( "8 bytes" )
	endswitch
	var text = name
	text = text + "!"
	std.io.println( text )
	return 0
endfunction
