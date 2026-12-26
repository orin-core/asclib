.section .text
.global __asc_removexattr

__asc_removexattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 235: removexattr
   movl $235, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret