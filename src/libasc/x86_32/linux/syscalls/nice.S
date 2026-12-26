.section .text
.global __asc_nice

__asc_nice:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 34: nice
   movl $34, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret