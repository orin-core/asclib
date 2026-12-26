.section .text
.global __asc_pwritev2

__asc_pwritev2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 379: pwritev2
   movl $379, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret