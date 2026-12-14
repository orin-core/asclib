.section .text
.global __asc_lchown

__asc_lchown:
    # rc a0 a1 a2
    # .  04 08 12

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edx

    # syscall 16: lchown
    movl $16, %ebx

    # syscall
    int $0x80

    # return 
    ret
