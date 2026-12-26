.section .text
.global __asc_setxattrat

__asc_setxattrat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 463: setxattrat
   movl $463, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret