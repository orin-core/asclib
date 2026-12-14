.section .text
.global __asc_read

__asc_read:
    # rc a0 a1 a2
    # . 04  08 12
    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edx

    # syscall 3: read
    movl $3, %eax

    # syscall
    int $0x80

    # return back
    ret
