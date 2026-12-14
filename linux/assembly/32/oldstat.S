.section .text
.global __asc_oldstat

__asc_oldstat:
    # rc a0 a1
    # .  04 08
    movl 4(%eax), %ebx
    movl 8(%eax), %ecx

    # syscall 18: oldstat
    movl $18, %eax

    # syscall
    int $0x80

    # return
    ret
