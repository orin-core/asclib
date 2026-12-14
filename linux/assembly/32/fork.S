.section .text
.global __asc_fork

__asc_fork:
    # syscall 2: fork
    movl $2, %eax

    # syscall
    int $0x80

    # return 
    ret
