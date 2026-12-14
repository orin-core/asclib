.section .text
.global __asc_unlink

__asc_unlink:
    # rc a0
    # .  04

    movl 4(%esp), %ebx

    # syscall 10: unlink
    movl $10, %eax

    # syscall
    int $0x80

    # return
    ret
