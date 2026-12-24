' EXPECT: exit 0
' OUTPUT: ab{1, 2}
' OUTPUT: 1 + 2.50
' OUTPUT: 
' OUTPUT: é line
' OUTPUT: hi
' OUTPUT: saved x
' OUTPUT: end
' std.io.out and std.io.error, which write directly to standard output and error
alias io = std.io

function Save( f mutable, text as String )
	f.println( "saved {}", text )
	f.flush( )
endfunction

function Main( ) as Int32
	io.print( "a" )
	io.out.print( "b" )
	io.out.println( { 1, 2 } )
	io.out.println( "{} + {:.2}", 1, 2.5 )
	io.out.println( )
	io.out.write( "é" )
	io.out.write_line( " line" )
	io.out.write_bytes( { 104 as UInt8 as Byte, 105 as UInt8 as Byte, 10 as UInt8 as Byte } )
	io.error.println( "to {}", "stderr" )
	var out = io.out
	Save( out, "x" )
	io.println( "end" )
	return 0
endfunction
