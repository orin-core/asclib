.section .text
.global __asc_getxattrat

__asc_getxattrat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 464: getxattrat
   movl $464, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret