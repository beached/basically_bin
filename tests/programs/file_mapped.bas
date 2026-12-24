' EXPECT: exit 0
' OUTPUT: 12 bytes, 2 lines, first 42
' OUTPUT: 12 units, 2 lines
' OUTPUT: 0 bytes, 0 lines
' OUTPUT: moved: 12
' OUTPUT: kept 12, 52
' OUTPUT: Cannot map this file does not exist.txt: No such file or directory (2)
' OUTPUT: Cannot map .: Is a directory
' Files whose bytes are read where the system has them.  The file's name has the
' process id in it, as the test can run more than once at the same time
alias io = std.io

declare function getpid lib "c" ( ) as Int32

unsafe function TestPath( ) as String
	return "basically_file_mapped_" + getpid( ) as String + ".txt"
endfunction

function Lines( bytes as Byte[] ) as Int64
	var lines = 0
	foreach b in bytes
		if b as UInt8 = 10 then
			lines = lines + 1
		endif
	next
	return lines
endfunction

function Lines( units as Char8[] ) as Int64
	var lines = 0
	foreach u in units
		if u = 10 as Char8 then
			lines = lines + 1
		endif
	next
	return lines
endfunction

function Describe( path as String )
	var f = io.MappedFile( path )
	var lines = 0
	f.read( function( bytes ) lines = Lines( bytes ) )
	io.print( "{} bytes, {} lines", f.size( ), lines )
	f.read( function( bytes )
		var first = 0
		if std.numeric.from_chars( bytes, first ).ok( ) then
			io.print( ", first {}", first )
		endif
	endfunction )
	io.println( )
endfunction

' It can be returned and moved, but not copied
function Open( path as String ) as io.MappedFile
	var f = io.MappedFile( path )
	return f
endfunction

function Fails( path as String, with_code as Boolean )
	try
		var f = io.MappedFile( path )
		_ = f
		io.println( "never" )
	catch( e as ErrorType )
		if with_code then
			io.println( "{} ({})", e.message( ), e.code )
		else
			io.println( e.message( ) )
		endif
	endtry
endfunction

unsafe function Main( ) as Int32
	var path = TestPath( )
	io.write_text( path, "42 one\ntwo\n\0" )
	Describe( path )

	var f = Open( path )
	f.read_units( function( units ) io.println( "{} units, {} lines", units.size( ), Lines( units ) ) )
	f.close( )
	if f.is_open( ) then
		return 1
	endif

	' There is nothing to map in an empty file
	var empty_path = path + ".empty"
	io.write_text( empty_path, "" )
	Describe( empty_path )
	var empty = io.MappedFile( empty_path )
	if not empty.is_open( ) or empty.size( ) <> 0 then
		return 2
	endif
	empty.read_units( function( units ) io.print( String( units ) ) )

	' What is taken is still mapped, and the variable can be used again
	f = Open( path )
	var moved = take( f )
	if f.is_open( ) or not moved.is_open( ) then
		return 3
	endif
	io.println( "moved: {}", moved.size( ) )
	f = Open( empty_path )
	if f.size( ) <> 0 then
		return 4
	endif

	' What is kept of the bytes is a copy, which outlives the file
	var kept as Byte[]
	moved.read( function( bytes ) kept = bytes )
	moved.close( )
	io.println( "kept {}, {}", kept.size( ), kept[0] as UInt8 )

	' More than a page
	var out = io.open_write( path )
	for n = 0 to 20000
		out.write_line( "line number " + n as String )
	next
	out.close( )
	var big = Open( path )
	var lines = 0
	big.read( function( bytes ) lines = Lines( bytes ) )
	if lines <> 20000 or big.size( ) <> io.read_bytes( path ).size( ) then
		return 5
	endif
	big.close( )

	io.delete_file( path )
	io.delete_file( empty_path )
	Fails( "this file does not exist.txt", true )
	Fails( ".", false )
	return 0
endfunction
