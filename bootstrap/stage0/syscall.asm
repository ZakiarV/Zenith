[BITS 64]

section .text
%include "bootstrap/stage0/includes/syscalls.inc"

; sys_read:
; Description:
; Reads a number of characters from a file descriptor into a buffer
;
; Arguments:
; - rdi: file descriptor
; - rsi: pointer to character buffer
; - rdx: number of characters to read
; Returns:
; - rax: number of characters read, -1 for failure
sys_read:
    push rbp
    mov rbp, rsp
    mov rax, SYS_READ
    syscall
    pop rbp
    ret

; sys_write:
; Description:
; Writes a number of characters from a buffer to a file descriptor
;
; Arguments:
; - rdi: file descriptor
; - rsi: pointer to character buffer
; - rdx: number of characters written
; Returns:
; - rax: number of characters written, -1 for failure
sys_write:
    push rbp
    mov rbp, rsp
    mov rax, SYS_WRITE
    syscall
    pop rbp
    ret

; sys_close:
; Description:
; Closes an open file descriptor
;
; Arguments:
; - rdi: file descriptor
; Returns:
; - rax: 0 for success, -1 for failure
sys_close:
    push rbp
    mov rbp, rsp
    mov rax, SYS_CLOSE
    syscall
    pop rbp
    ret

; sys_fstat:
; Description:
; Writes the "stat" structure for a particular file using a file descriptor to a buffer
;
; Arguments:
; - rdi: file descriptor
; - rsi: pointer to buffer for "stat" struct
; Returns:
; - rax: 0 for success, -1 for failure
sys_fstat:
    push rbp
    mov rbp, rsp
    mov rax, SYS_FSTAT
    syscall
    pop rbp
    ret

; sys_lseek:
; Description:
; Repositions the offset of the file descriptor
;
; Arguments:
; - rdi: file descriptor
; - rsi: offset to set
; - rdx: whence (SEEK_SET, SEEK_CUR, SEEK_END)
; Returns:
; - rax: resulting offset location, -1 for failure
sys_lseek:
    push rbp
    mov rbp, rsp
    mov rax, SYS_LSEEK
    syscall
    pop rbp
    ret

; sys_mmap:
; Description:
; Maps files or devices into memory and is used to allocate memory for general purposes
;
; Arguments:
; - rdi: starting address for the new mapping (0 for kernel to choose)
; - rsi: length of the mapping
; - rdx: desired memory protection of the mapping
; - r10: flags for the mapping
; - r8: file descriptor of the file to be mapped
; - r9: offset in the file from which to start the mapping
; Returns:
; - rax: address of the mapped area, -1 for failure
sys_mmap:
    push rbp
    mov rbp, rsp
    mov rax, SYS_MMAP
    syscall
    pop rbp
    ret

; sys_munmap:
; Description:
; Unmaps a mapped region of memory
;
; Arguments:
; - rdi: starting address of the mapped region
; - rsi: length of the mapped region
; Returns:
; - rax: 0 for success, -1 for failure
sys_munmap:
    push rbp
    mov rbp, rsp
    mov rax, SYS_MUNMAP
    syscall
    pop rbp
    ret

; sys_exit:
; Description:
; Terminates the calling process
;
; Arguments:
; - rdi: exit status
; Returns:
; - Does not return
sys_exit:
    push rbp
    mov rbp, rsp
    mov rax, SYS_EXIT
    syscall

; sys_openat:
; Description:
; Opens a file relative to a directory file descriptor
;
; Arguments:
; - rdi: directory file descriptor
; - rsi: pointer to filename
; - rdx: flags for opening the file
; - r10: mode for the file (permissions)
; Returns:
; - rax: file descriptor for the opened file, -1 for failure
sys_openat:
    push rbp
    mov rbp, rsp
    mov rax, SYS_OPENAT
    syscall
    pop rbp
    ret
