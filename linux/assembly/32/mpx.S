.section .text
.global __asc_mpx

__asc_mpx:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 56: mpx
   movl $56, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret