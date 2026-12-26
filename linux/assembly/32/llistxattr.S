.section .text
.global __asc_llistxattr

__asc_llistxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 233: llistxattr
   movl $233, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret