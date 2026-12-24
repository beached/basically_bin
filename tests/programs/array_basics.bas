' EXPECT: exit 0
' Creating arrays, literals, and reading and writing elements
function Main( ) as Int32
	var a = Int32[3]
	if a.size( ) <> 3 or a[0] <> 0 or a[2] <> 0 then
		return 1
	endif
	a[1] = 5
	a[2] = a[1] + 1
	if a[1] <> 5 or a[2] <> 6 then
		return 2
	endif
	var b = Int32[4]( 7 )
	if b.size( ) <> 4 or b[0] <> 7 or b[3] <> 7 then
		return 3
	endif
	var c = Int64[0]
	var d as Float64[]
	if not c.is_empty( ) or not d.is_empty( ) or c.rank( ) <> 1 then
		return 4
	endif
	var e = {1, 2, 3, 4}
	if not( e is Int64[] ) or e.size( ) <> 4 or e[3] <> 4 then
		return 5
	endif
	var f = {1, 2} as Int32[]
	if not( f is Int32[] ) or f[1] <> 2 then
		return 6
	endif
	' Elements are widened to the literal's type
	var small = Int8( 3 )
	var g = {small, 4} as Int32[]
	if g[0] <> 3 or g[1] <> 4 then
		return 7
	endif
	var h = {1.5, 2.5}
	if not( h is Float64[] ) or h[1] <> 2.5 then
		return 8
	endif
	var flags = Boolean[2]( true )
	if not flags[1] or flags.size( 0 ) <> 2 then
		return 9
	endif
	var n = 3
	var sized = Int64[n * 2]
	if sized.size( ) <> 6 then
		return 10
	endif
	return 0
endfunction
