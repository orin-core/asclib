.section .text
.global __asc_fremovexattr

__asc_fremovexattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 237: fremovexattr
   movl $237, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret