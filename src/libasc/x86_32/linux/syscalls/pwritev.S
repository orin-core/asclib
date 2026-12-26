.section .text
.global __asc_pwritev

__asc_pwritev:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 334: pwritev
   movl $334, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret