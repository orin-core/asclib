.section .text
.global __asc_writev

__asc_writev:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 146: writev
   movl $146, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret