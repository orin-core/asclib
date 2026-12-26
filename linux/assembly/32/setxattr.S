.section .text
.global __asc_setxattr

__asc_setxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 226: setxattr
   movl $226, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret