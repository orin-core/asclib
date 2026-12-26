.section .text
.global __asc_msgrcv

__asc_msgrcv:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 401: msgrcv
   movl $401, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret