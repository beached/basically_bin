' EXPECT: exit 0
' OUTPUT: 42 {1, 2} Point { x = 1, y = 2.5 }
' OUTPUT: literal {braces} stay
' OUTPUT: 
' OUTPUT: [   7] 3.14 a
' OUTPUT: made 5
' OUTPUT: no new line
' File.print and File.println: the same as std.io's, but written to a file
alias io = std.io

declare function getpid lib "c" ( ) as Int32

class Point
	var x = 1
	var y = 2.5
endclass

unsafe function TestPath( ) as String
	return "basically_file_print_" + getpid( ) as String + ".txt"
endfunction

function Main( ) as Int32
	var path = TestPath( )
	var f = io.open_write( path )
	f.print( 42 )
	f.print( " {} ", { 1, 2 } )
	f.println( Point( ) )
	' One argument is not a format
	f.println( "literal {braces} stay" )
	f.println( )
	f.println( "[{:>4}] {:.2} {}", 7, 3.14159, "a" )
	' A format made when the program runs
	var format = "made "
	format.append( "{}" )
	f.println( format, 5 )
	f.print( "no new line" )
	f.close( )
	var text = io.read_text( path )
	io.delete_file( path )
	io.println( text )
	return 0
endfunction
