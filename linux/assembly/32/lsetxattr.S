.section .text
.global __asc_lsetxattr

__asc_lsetxattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 227: lsetxattr
   movl $227, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret