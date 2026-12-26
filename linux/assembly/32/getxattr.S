.section .text
.global __asc_getxattr

__asc_getxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 229: getxattr
   movl $229, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret