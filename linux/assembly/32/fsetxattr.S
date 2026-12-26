.section .text
.global __asc_fsetxattr

__asc_fsetxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 228: fsetxattr
   movl $228, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret