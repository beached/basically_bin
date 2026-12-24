' EXPECT: error a LIB function cannot give a Int32[const 4]
declare function give lib "c" ( ) as Int32[const 4]

function Main( args as String[] ) as Int32
	return 0
endfunction
