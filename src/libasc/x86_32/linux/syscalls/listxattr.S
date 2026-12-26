.section .text
.global __asc_listxattr

__asc_listxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 232: listxattr
   movl $232, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret