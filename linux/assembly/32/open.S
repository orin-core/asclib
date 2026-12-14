.section .text
.global __asc_open

__asc_open:
    # rc a0 a1 a2
    # .  04 08 12

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edx

    # syscall 5: open
    movl $5, %eax

    # syscall
    int $0x80

    # return 
    ret
