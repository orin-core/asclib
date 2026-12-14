.section .text
.global __asc_link

__asc_link:
    # rc a0 a1
    # .  04 08

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

    # syscall 9: link 
    movl $9, %eax

    # syscall
    int $0x80

    # return
    ret
