.section .text
.global __asc_creat

__asc_creat:
    # rc a0 a1
    # .  04 08

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

    # syscall 8: creat
    movl $8, %eax

    # syscall
    int $0x80

    # return 
    ret
