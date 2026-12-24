' EXPECT: error Unknown INTRINSIC "frobnicate" of Frob
' FLAGS: --allow-reserved
declare function Frob intrinsic "frobnicate" ( a as Int32 ) as Int32

function Main( args as String[] ) as Int32
	return Frob( 1 )
endfunction
