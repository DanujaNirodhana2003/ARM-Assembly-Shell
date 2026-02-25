.section .data
msg:
    .asciz "Hello, World!\n"   @ message string with newline

.section .text
.global _start

_start:
    @ write(int fd, const void *buf, size_t count)
    mov r0, #1          @ file descriptor 1 = stdout
    ldr r1, =msg        @ pointer to message
    ldr r2, =14         @ length of message (including newline)
    mov r7, #4          @ syscall number for sys_write
    swi 0               @ make syscall

    @ exit(int status)
    mov r0, #0          @ status = 0
    mov r7, #1          @ syscall number for sys_exit
    swi 0               @ make syscall
