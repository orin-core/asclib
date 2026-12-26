.section .text
.global __asc_sendto

__asc_sendto:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 369: sendto
   movl $369, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret