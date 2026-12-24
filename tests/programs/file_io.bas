' EXPECT: exit 0
' OUTPUT: line 1: first
' OUTPUT: line 2: 
' OUTPUT: line 3: third
' OUTPUT: line 4: last
' Writing and reading files.  The file's name has the process id in it, as the
' test can run more than once at the same time
' The file functions are in std.io
alias io = std.io

declare function getpid lib "c" ( ) as Int32

unsafe function TestPath( ) as String
	return "basically_file_io_" + getpid( ) as String + ".txt"
endfunction

' Lines, with "\r\n" and a last line without a new line
function Lines( path as String )
	io.write_text( path, "first\r\n\nthird\nlast" )
	var f = io.open_read( path )
	var n = 0
	while not f.at_end( )
		n = n + 1
		io.println( "line {}: {}", n, f.read_line( ) )
	wend
endfunction

' A File can be moved, such as into a function, but not copied
function Count( f as io.File mutable ) as Int64
	var count = 0
	while not f.at_end( )
		_ = f.read_line( )
		count = count + 1
	wend
	return count
endfunction

unsafe function Main( ) as Int32
	var path = TestPath( )
	Lines( path )

	' Appending, and the whole file as text
	io.append_text( path, "\nmore" )
	if io.read_text( path ) <> "first\r\n\nthird\nlast\nmore" then
		return 1
	endif

	' Bytes go through exactly, even ones that are not UTF-8, or 0
	var bytes = { 104 as UInt8 as Byte, 255 as UInt8 as Byte, 0 as UInt8 as Byte, 105 as UInt8 as Byte }
	io.write_bytes( path, bytes )
	var back = io.read_bytes( path )
	if back.size( ) <> 4 or back[1] as UInt8 <> 255 or back[2] as UInt8 <> 0 or back[3] as UInt8 <> 105 then
		return 2
	endif
	' As text, the byte that is not UTF-8 becomes U+FFFD
	if io.read_text( path ) <> "h\uFFFD\0i" then
		return 3
	endif

	' Reading part at a time
	var f = io.open_read( path )
	var two = f.read_bytes( 2 )
	var rest = f.read_bytes( 10 )
	if two.size( ) <> 2 or rest.size( ) <> 2 or not f.at_end( ) or f.read_bytes( 1 ).size( ) <> 0 then
		return 4
	endif
	f.close( )
	if f.is_open( ) then
		return 5
	endif

	' More than one buffer's worth, a line at a time
	var out = io.open_write( path )
	for n = 0 to 20000
		out.write_line( "line number " + n as String )
	next
	out.close( )
	var big = io.open_read( path )
	var moved = take( big )
	if big.is_open( ) or Count( moved ) <> 20000 then
		return 6
	endif

	io.delete_file( path )
	if io.file_exists( path ) then
		return 7
	endif
	return 0
endfunction
