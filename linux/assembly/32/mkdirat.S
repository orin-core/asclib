.section .text
.global __asc_mkdirat

__asc_mkdirat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 296: mkdirat
   movl $296, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret