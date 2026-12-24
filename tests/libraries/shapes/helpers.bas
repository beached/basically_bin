namespace shapes
	private const secret = 40

	private class Hidden
		const value = 2
	endclass

	class Box( of T )
		alias Value = T
		var value as T
	endclass

	' Edge hides the namespace's, and Area is the namespace's
	class Tile
		alias Edge = Int32
		alias Size = Area
		private alias Secret = Int64
		var edge as Edge
	endclass

	alias Edge = String
	alias Area = Float32

	function boxed( of T )( value as T ) as Box( of T )
		var result as Box( of T )
		result.value = value
		return result
	endfunction

	' A CONST of a class that only the program has
	function corners( T as Type const ) as Int64
		return T.corners
	endfunction

	' An ALIAS of a class that only the program has
	function side( T as Type const ) as T.Side
		return T.Side( ) + 1
	endfunction

	private function hidden( ) as Int64
		return secret + Hidden.value
	endfunction

	function answer( ) as Int64
		return hidden( )
	endfunction

	' Not used, so it is not checked
	function broken( ) as Int64
		return no_such_function( )
	endfunction

	' A local name hides the namespace's, but only in its block
	function scopes( ) as Int64
		var total = 0
		for secret = 0 to 3
			total = total + secret
		next
		var double = function( secret as Int64 ) secret * 2
		if total > 0 then
			var answer = 100
			total = total + answer
		endif
		return total + double( 1 ) + secret + answer( )
	endfunction

	namespace deep
		function same( ) as Int64
			return answer( )
		endfunction
	endnamespace

	function nested( ) as Int64
		return deep.same( )
	endfunction

	function apply( f, value )
		return f( value )
	endfunction
endnamespace
