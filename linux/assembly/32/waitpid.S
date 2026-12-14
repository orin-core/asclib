.section .text
.gobal __asc_waitpid

__asc_waitpid:
    # rc a0 a1 a2
    # .  04 08 12
    
    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edx

    # syscall 7: waitpid
    movl $7, %eax

    # syscall
    int $0x80

    # return
    ret
