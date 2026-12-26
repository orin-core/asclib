.section .text
.global __asc_adjtimex

__asc_adjtimex:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 124: adjtimex
   movl $124, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret