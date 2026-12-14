.section .text
.global __asc_chmod

__asc_chmod:
    # rc a0 a1
    # .  04 08

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

    # syscall 15: chmod
    movl $15, %eax

    # sycall
    int $0x80

    # return
    ret
