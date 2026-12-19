; Constants for file operations
; This includes modes for opening files, flags for file descriptors, and other related constants.

; File Flags
O_RDONLY  equ 0x0000  ; Open for reading only
O_WRONLY  equ 0x0001  ; Open for writing only
O_RDWR    equ 0x0002  ; Open for reading and writing
O_CREATE  equ 0x0040  ; Create file if it does not exist
O_EXCL    equ 0x0080  ; Exclusive use flag
O_TRUNC   equ 0x0200  ; Truncate file to zero length
O_APPEND  equ 0x0400  ; Append to the end of the file
O_CLOEXEC equ 0x80000 ; Close on exec flag

; File Permission Modes
O_USER_READ     equ 0x0100 ; User read permission
O_USER_WRITE    equ 0x0080 ; User write permission
O_USER_EXECUTE  equ 0x0040 ; User execute permission
O_GROUP_READ    equ 0x0020 ; Group read permission
O_GROUP_WRITE   equ 0x0010 ; Group write permission
O_GROUP_EXECUTE equ 0x0008 ; Group execute permission
O_OTHER_READ    equ 0x0004 ; Other read permission
O_OTHER_WRITE   equ 0x0002 ; Other write permission
O_OTHER_EXECUTE equ 0x0001 ; Other execute permission

; Common Flag Combinations
FF_READONLY  equ O_RDONLY                                  ; Open for reading only
FF_WRITEONLY equ O_WRONLY                                  ; Open for writing only
FF_READWRITE equ O_RDWR                                    ; Open for reading and writing
FF_CREATEO   equ O_CREATE | O_TRUNC | O_WRONLY             ; Create file with overwrite if it exists, write only
FF_CREATE    equ O_WRONLY | O_CREATE | O_EXCL              ; Create file, fail if it exists, write only
FF_APPEND    equ O_WRONLY | O_APPEND                       ; Open for writing, append to end of file
FF_APPENDCW  equ O_WRONLY | O_APPEND | O_CREATE            ; Open for writing, append to end of file, create if it does not exist
FF_APPENDCRW equ O_RDWR | O_CREATE | O_APPEND              ; Open for reading and writing, create if it does not exist, append to end of file
FF_RDWRC     equ O_RDWR | O_CREATE                         ; Open for reading and writing, create if it does not exist

; Common File Permissions
; User read and write permissions
FM_URW            equ O_USER_READ | O_USER_WRITE
; User read/write, group read, other read
FM_URW_GR_OR      equ O_USER_READ | O_USER_WRITE | O_GROUP_READ | O_OTHER_READ
; User read/write, group read/write, other read/write
FM_URW_GRW_ORW    equ O_USER_READ | O_USER_WRITE | O_GROUP_READ | O_GROUP_WRITE | O_OTHER_READ | O_OTHER_WRITE
; User read, write, execute permissions
FM_URWX           equ O_USER_READ | O_USER_WRITE | O_USER_EXECUTE
; User read/write/execute, group read/execute, other read/execute
FM_URWX_GRX_ORX   equ O_USER_READ | O_USER_WRITE | O_USER_EXECUTE | O_GROUP_READ | O_GROUP_EXECUTE | O_OTHER_READ | O_OTHER_EXECUTE
; User read/write/execute, group read/write/execute, other read/write/execute [DO NOT USE THIS]
FM_URWX_GRWX_ORWX equ O_USER_READ | O_USER_WRITE | O_USER_EXECUTE | O_GROUP_READ | O_GROUP_WRITE | O_GROUP_EXECUTE | O_OTHER_READ | O_OTHER_WRITE | O_OTHER_EXECUTE

; File permissions for private files (user read/write only)
MODE_PRIVATE equ FM_URW
; File permissions for default files (user read/write, group read, other read)
MODE_DEFAULT equ FM_URW_GRW_ORW
; File permissions for executable files (user read/write/execute, group read/execute, other read/execute)
MODE_EXECUTABLE equ FM_URWX_GRX_ORX

; Directory Descriptors
AT_FDCWD equ -100 ; Special value for current working directory

; Seek Origins
SEEK_SET equ 0 ; Seek from beginning of file
SEEK_CUR equ 1 ; Seek from current position
SEEK_END equ 2 ; Seek from end of file