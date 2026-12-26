.section .text
.global __asc_lremovexattr

__asc_lremovexattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 236: lremovexattr
   movl $236, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret