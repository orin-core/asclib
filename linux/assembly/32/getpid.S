.section .text
.global __asc_getpid

__asc_getpid:
    
    # syscall 20: getpid
    movl $20, %eax

    # syscall
    int $0x80

    # return
    ret
