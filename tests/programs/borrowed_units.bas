' EXPECT: exit 0
' The units of a literal are borrowed from read-only data.  Every change that
' does not make the array grow has to copy them first
function Set( c as Char8 mutable )
	c = 120 as Char8
endfunction

function Same( units as Char8[], text as String ) as Boolean
	return String( units ) = text
endfunction

function Main( ) as Int32
	var original = "abcd".code_units( )
	var x = 120 as Char8
	var a = original
	a[1] = x
	var b = original
	Set( b[0] )
	var c = original
	c.remove( 1 )
	var d = original
	d.fill( x )
	var e = original
	e.reverse( )
	var f = original
	foreach unit in f
		unit = x
	next
	var g = original
	var last = g.pop( )
	g.append( x )
	var h = original
	h.resize( 2 )
	h[1] = x
	var i = original
	i.insert( 0, x )
	var j = original
	j.append_all( j )
	if not ( Same( a, "axcd" ) and Same( b, "xbcd" ) and Same( c, "acd" ) and Same( d, "xxxx" ) and Same( e, "dcba" ) ) then
		return 1
	endif
	if not ( Same( f, "xxxx" ) and Same( g, "abcx" ) and Same( h, "ax" ) and Same( i, "xabcd" ) and Same( j, "abcdabcd" ) ) then
		return 2
	endif
	if not Same( original, "abcd" ) or last <> 100 as Char8 then
		return 3
	endif
	return 0
endfunction
