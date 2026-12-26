.section .text
.global __asc_getdents

__asc_getdents:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 141: getdents
   movl $141, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret