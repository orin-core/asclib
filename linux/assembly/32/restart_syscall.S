.section .text
.global __asc_restart_syscall

__asc_restart_syscall:
    # syscall 0: restart_stscall
    movl $0, %eax

    # syscall
    int $0x80

    # return
    ret
