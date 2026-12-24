' EXPECT: exit 0
' OUTPUT: kept 1
' OUTPUT: value 7
' OUTPUT: text ok
' OUTPUT: flag true
' OUTPUT: finally ran
' OUTPUT: caught 9
' OUTPUT: outer 42
' OUTPUT: second 5
' OUTPUT: task 7
' OUTPUT: task threw 6
import std.task


' Each of these can throw, and with n = 0 catches an error of its own first,
' which must not look like one of theirs to their caller

function Fail( n as Int64 )
	throw n
endfunction

function Handled( n as Int64 )
	if n > 0 then
		throw n
	endif
	try
		Fail( 3 )
	catch( _ as Int64 )
	endtry
endfunction

function Value( n as Int64 ) as Int64
	Handled( n )
	return 7
endfunction

function Text( n as Int64 ) as String
	Handled( n )
	return "ok"
endfunction

function Flag( n as Int64 ) as Boolean
	Handled( n )
	return n = 0
endfunction

' The finally handles an error of its own while another leaves
function Cleans( n as Int64 )
	try
		Fail( n )
	finally
		try
			Handled( 4 )
		catch( _ as Int64 )
		endtry
		std.io.println( "finally ran" )
	endtry
endfunction

function Rethrows( n as Int64 ) as Int64
	try
		return Value( n )
	catch( e as Int64 )
		Handled( 0 )
		throw e * 2
	endtry
endfunction

function Main( ) as Int32
	try
		Handled( 0 )
		std.io.println( "kept {}", 1 )
		std.io.println( "value {}", Value( 0 ) )
		std.io.println( "text {}", Text( 0 ) )
		std.io.println( "flag {}", Flag( 0 ) )
		Cleans( 9 )
	catch( e as Int64 )
		std.io.println( "caught {}", e )
	endtry
	try
		var x = Rethrows( 21 )
		std.io.println( "not reached {}", x )
	catch( e as Int64 )
		std.io.println( "outer {}", e )
	endtry
	try
		var n = Value( 0 ) - 2
		Handled( n )
	catch( e as Int64 )
		std.io.println( "second {}", e )
	endtry
	try
		var good = std.task.run( function( ) Value( 0 ) )
		' Never waited for, so it is destroyed without its result being taken
		var unused = std.task.run( function( ) Text( 0 ) )
		_ = unused
		std.io.println( "task {}", std.task.wait( good ) )
		var bad = std.task.run( function( ) Value( 6 ) )
		std.io.println( "not reached {}", std.task.wait( bad ) )
	catch( e as Int64 )
		std.io.println( "task threw {}", e )
	endtry
	return 0
endfunction
