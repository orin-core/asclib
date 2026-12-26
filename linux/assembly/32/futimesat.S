.section .text
.global __asc_futimesat

__asc_futimesat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 299: futimesat
   movl $299, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret