import maths

alias m = maths

namespace shapes
	const unit = 1.0

	private alias Real = Float64

	class Circle
		private var radius = unit

		function Circle( )
		endfunction

		function Circle( radius as Real )
			self.radius = radius
		endfunction

		function area( ) as Real
			return m.pi * m.square( radius )
		endfunction

		function twice( ) as Circle
			return Circle( radius * 2.0 )
		endfunction

		function size( ) as Real
			return radius
		endfunction
	endclass

	function area( radius as Real ) as Real
		return Circle( radius ).area( )
	endfunction
endnamespace

operator +( lhs as shapes.Circle, rhs as shapes.Circle ) as shapes.Circle
	return shapes.Circle( lhs.size( ) + rhs.size( ) )
endoperator
