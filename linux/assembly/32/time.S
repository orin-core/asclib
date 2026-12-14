.section .text
.global __asc_time

__asc_time:
    # rc a0
    # .  04

    movq 4(%esp), %ebx

    # syscall 13: time
    movq $13, %eax

    # syscall
    int $0x80

    # return
    ret
