.section .text
.global __asc_flistxattr

__asc_flistxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 234: flistxattr
   movl $234, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret