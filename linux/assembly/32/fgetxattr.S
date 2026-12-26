.section .text
.global __asc_fgetxattr

__asc_fgetxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 231: fgetxattr
   movl $231, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret