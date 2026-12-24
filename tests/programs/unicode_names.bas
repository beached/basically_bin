' EXPECT: exit 0
' OUTPUT: 1 2 3 4 5
' OUTPUT: 7 Größe { höhe = 7 }
' OUTPUT: 9
' OUTPUT: 🙂 →
' Names can have the letters, digits and marks of any script, and comments and
' strings can have anything that does not change the direction of text: 🙂 →
class Größe
	var höhe = 7

	function ~Größe( )
	endfunction
endclass

function 面積( 幅 as Int64, 高さ as Int64 ) as Int64
	return 幅 * 高さ
endfunction

function Main( ) as Int32
	var café = 1
	var имя = 2
	var _é1 = 3
	var x٣ = 4
	var हिन्दी = 5
	std.io.println( "{} {} {} {} {}", café, имя, _é1, x٣, हिन्दी )
	var g as Größe
	std.io.println( "{} {}", g.höhe, g )
	std.io.println( 面積( 3, 3 ) )
	std.io.println( "🙂 →" )
	return 0
endfunction
