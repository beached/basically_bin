' EXPECT: exit 0
' OUTPUT: 1500ms 90min 36h 2d 5us 2.5s 3[1/60]s 4[604800]s
' OUTPUT: 90000 90 5400 1500000000
' OUTPUT: 1 2 2 2 -1 -2 -1 -2
' OUTPUT: 2 4 2 3
' OUTPUT: 2 3 2 4 0 2
' OUTPUT: 3661s 58min 1.5s 6
' OUTPUT: true true true false true
' OUTPUT: true false true false true false false
' OUTPUT: 5s 10h -3min 3min 30s 2 1s
' OUTPUT: 0.5 1.5min 90
' OUTPUT: 12 200 18446744073709551615ns
' OUTPUT: 10000000000000000000000[1/1000000000000]s 10000000000s
' OUTPUT: 0[1/6]s 5[1/6]s
' OUTPUT: true true
' std.time.BasicDuration: lengths of time in any unit and representation
import std.time

alias Frames = std.time.BasicDuration( of Int32, std.Ratio( of 1, 60 ) )
alias FloatSeconds = std.time.BasicDuration( of Float64, std.One )
alias FloatMinutes = std.time.BasicDuration( of Float64, std.Ratio( of 60, 1 ) )

function Rounded( ms as Int64 ) as Int64
	return std.time.Milliseconds( ms ).round( std.time.Seconds ).count( )
endfunction

function Main( ) as Int32
	std.io.println( "{} {} {} {} {} {} {} {}", std.time.Milliseconds( 1500 ), std.time.Minutes( 90 ), std.time.Hours( 36 ), std.time.Days( 2 ), std.time.Microseconds( 5 ), FloatSeconds( 2.5 ), Frames( 3 ), std.time.Weeks( 4 ) )

	' What loses nothing converts with AS
	var minutes = std.time.Minutes( 90 )
	std.io.println( "{} {} {} {}", ( std.time.Seconds( 90 ) as std.time.Milliseconds ).count( ), minutes.count( ), ( minutes as std.time.Seconds ).count( ), std.time.seconds( 1.5 ).count( ) )

	' The rest says how
	var some = std.time.Milliseconds( 1600 )
	var less = std.time.Milliseconds( -1600 )
	std.io.println( "{} {} {} {} {} {} {} {}", some.cast( std.time.Seconds ).count( ), some.ceil( std.time.Seconds ).count( ), some.round( std.time.Seconds ).count( ), std.time.Seconds( 2 ).ceil( std.time.Seconds ).count( ), less.cast( std.time.Seconds ).count( ), less.floor( std.time.Seconds ).count( ), less.ceil( std.time.Seconds ).count( ), less.round( std.time.Seconds ).count( ) )
	std.io.println( "{} {} {} {}", Rounded( 2500 ), Rounded( 3500 ), Rounded( 2499 ), Rounded( 2501 ) )

	std.io.println( "{} {} {} {} {} {}", FloatSeconds( 2.75 ).floor( std.time.Seconds ).count( ), FloatSeconds( 2.75 ).ceil( std.time.Seconds ).count( ), FloatSeconds( 2.5 ).round( std.time.Seconds ).count( ), FloatSeconds( 3.5 ).round( std.time.Seconds ).count( ), std.time.Milliseconds( 5 ).floor( std.time.BasicDuration( of UInt64, std.One ) ).count( ), std.time.Milliseconds( 1500 ).round( std.time.BasicDuration( of UInt64, std.One ) ).count( ) )

	' Different units meet in one that loses nothing
	std.io.println( "{} {} {} {}", std.time.Hours( 1 ) + std.time.Minutes( 1 ) + std.time.Seconds( 1 ), std.time.Hours( 1 ) - std.time.Minutes( 2 ), std.time.seconds( 1 ) + std.time.Milliseconds( 500 ), std.time.Minutes( 1 ) / std.time.Seconds( 10 ) )
	std.io.println( "{} {} {} {} {}", std.time.Minutes( 1 ) = std.time.Seconds( 60 ), std.time.Minutes( 1 ) > std.time.Seconds( 59 ), std.time.Milliseconds( 1 ) <> std.time.Microseconds( 1 ), std.time.Days( 1 ) <= std.time.Hours( 23 ), std.time.Milliseconds( -1 ) < std.time.Nanoseconds( 0 ) )

	' Not possible: losing a part of a unit or of a number, and adding an integer
	' to a floating point number
	std.io.println( "{} {} {} {} {} {} {}", std.refl.valid( minutes as std.time.Seconds ), std.refl.valid( minutes as std.time.Hours ), std.refl.valid( minutes as FloatSeconds ), std.refl.valid( FloatSeconds( 1.0 ) as std.time.Seconds ), std.refl.valid( some + minutes ), std.refl.valid( some + FloatSeconds( 1.0 ) ), std.refl.valid( std.time.BasicDuration( of Int64, std.Ratio( of 0, 1 ) )( ) ) )

	std.io.println( "{} {} {} {} {} {} {}", std.time.Seconds( 10 ) / 2, 2 * std.time.Hours( 5 ), -std.time.Minutes( 3 ), std.time.Minutes( -3 ).abs( ), std.time.Minutes( 1 ) % std.time.Seconds( 45 ) + std.time.Seconds( 15 ), std.time.Hours( 2 ) / std.time.Hours( 1 ), std.time.Seconds( 61 ) % std.time.Minutes( 1 ) )
	std.io.println( "{} {} {}", std.time.Milliseconds( 500 ).seconds( ), std.time.Seconds( 90 ) as FloatMinutes, FloatMinutes( 1.5 ).cast( std.time.Seconds ).count( ) )

	' Other representations
	alias Unsigned = std.time.BasicDuration( of UInt64, std.Nano )
	alias Large = std.time.BasicDuration( of Int128, std.Ratio( of 1, 1000000000000 ) )
	std.io.println( "{} {} {}", std.time.Milliseconds( 200 ).cast( Frames ).count( ), Frames( 12 ).cast( std.time.Milliseconds ).count( ), Unsigned( UInt64( 18446744073709551615 ) ) )
	var large = std.time.Seconds( 10000000000 ) as Large
	std.io.println( "{} {}", large, large.cast( std.time.Seconds ) )
	alias Halves = std.time.BasicDuration( of Int64, std.Ratio( of 1, 2 ) )
	alias Thirds = std.time.BasicDuration( of Int64, std.Ratio( of 1, 3 ) )
	std.io.println( "{} {}", Halves( 2 ) - Thirds( 3 ), Halves( 1 ) + Thirds( 1 ) )

	' Every length of time can be waited for and added to an Instant
	var start = std.time.now( )
	std.time.sleep( Frames( 1 ) )
	std.time.sleep( FloatSeconds( 0.001 ) )
	std.io.println( "{} {}", std.time.now( ) - start > Frames( 1 ), start + std.time.Hours( 1 ) - std.time.Minutes( 60 ) = start )
	return 0
endfunction
