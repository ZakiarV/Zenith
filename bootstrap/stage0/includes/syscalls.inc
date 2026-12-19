; Syscall values for x86_64 Linux
; These are used in the syscall.asm file to make syscalls to the kernel.
 
; Syscall numbers
SYS_READ equ 0
SYS_WRITE equ 1
SYS_OPEN equ 2
SYS_CLOSE equ 3
SYS_FSTAT equ 5
SYS_LSEEK equ 8
SYS_MMAP equ 9
SYS_MUNMAP equ 11
SYS_EXIT equ 60
SYS_OPENAT equ 257
 