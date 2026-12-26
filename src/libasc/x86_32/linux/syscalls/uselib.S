.section .text
.global __asc_uselib

__asc_uselib:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 86: uselib
   movl $86, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret