.section .text
.global __asc_lgetxattr

__asc_lgetxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 230: lgetxattr
   movl $230, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret