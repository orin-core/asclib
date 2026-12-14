.section .text
.global __asc_close

__asc_close:
    # rc a0
    # .  04

    movl 4(%esp), %ebx
     
    # syscall 6: close
    movl $6, %eax

    # syscall
    int $0x80

    # return
    ret
