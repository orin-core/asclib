.section .text
.global __asc_mknod

__asc_mknod:
    # rc a0 a1 a2
    # .  04 08 12

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edx

    # syscall 14: mknod
    movl $14, %eax

    # syscall 
    int $0x80

    # return
    ret
