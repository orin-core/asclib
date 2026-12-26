.section .text
.global __asc_getcpu

__asc_getcpu:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 318: getcpu
   movl $318, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret