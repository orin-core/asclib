.section .text
.global __asc_exit

__asc_exit:
    # rc a0
    # .  04
    movl 4(%esp), %ebx
    
    # syscall 1: exit
    movl $1, %eax
    
    # syscall
    int $0x80

    # No return
