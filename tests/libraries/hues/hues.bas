namespace hues
	public enum Hue as UInt8
		red
		green = 5
	endenum

	private enum Hidden
		secret
	endenum

	public function Mix( ) as Hue
		if Hidden.secret as Int32 = 0 then
			return Hue.green
		endif
		return Hue.red
	endfunction
endnamespace
