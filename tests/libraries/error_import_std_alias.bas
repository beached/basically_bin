' EXPECT: error std.task is a library that this file does not import.  Add: import std.task
alias task = std.task

function Main( args as String[] ) as Int32
	return 0
endfunction
