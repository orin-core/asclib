.section .text
.global __asc_finit_module

__asc_finit_module:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 350: finit_module
   movl $350, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret