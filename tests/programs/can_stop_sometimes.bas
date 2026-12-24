' EXPECT: exit 0
' FLAGS: -O2
' A program that can end in another way gives no warning, though one way through
' it always stops at a violation
function Main( args as String[] ) as Int32
	var zero = 0
	if args.size( ) > 100 then
		return (10 / zero) as Int32
	endif
	return 0
endfunction
