' EXPECT: exit 0
' OUTPUT: written by a system call
' OUTPUT: 25 true -9
' OUTPUT: 120 120 120 0
' System calls on Linux: write, getpid, close with an error, and mmap and
' munmap.  x86-64 numbers them its own way, and AArch64 and RISC-V share
' Linux's generic numbers.  The SWITCH is decided when compiling
declare function getpid lib "c" ( ) as Int32
declare function memset lib "c" ( memory as Handle, value as Int32, count as UInt64 ) as Handle

' The numbers of the system calls used
function Number( name as String ) as Int64
	var numbers = { 64, 172, 57, 222, 215 }
	if std.target.arch = "x86_64" then
		numbers = { 1, 39, 3, 9, 11 }
	endif
	switch name
	case "write"
		return numbers[0]
	case "getpid"
		return numbers[1]
	case "close"
		return numbers[2]
	case "mmap"
		return numbers[3]
	default
		return numbers[4]
	endswitch
endfunction

unsafe function Main( ) as Int32
	var text = "written by a system call\n".code_units( )
	var written = std.sys.syscall( Number( "write" ), 1, std.sys.address( text ), text.size( ) )
	' The same process id as libc gives, and a negative errno: EBADF is 9
	var pid = std.sys.syscall( Number( "getpid" ) )
	var closed = std.sys.syscall( Number( "close" ), -1 )
	std.io.println( "{} {} {}", written, pid = getpid( ) as Int64, closed )
	' A page of memory: PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS
	var page = std.sys.syscall( Number( "mmap" ), 0, 4096, 3, 34, -1, 0 )
	var memory = std.sys.to_handle( page )
	_ = memset( memory, 120, 4096 )
	var bytes as UInt8[]
	copy_from_handle( memory, 3, bytes )
	var unmapped = std.sys.syscall( Number( "munmap" ), std.sys.address( memory ), 4096 )
	std.io.println( "{} {} {} {}", bytes[0], bytes[1], bytes[2], unmapped )
	return 0
endfunction
