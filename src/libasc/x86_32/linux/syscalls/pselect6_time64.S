.section .text
.global __asc_pselect6_time64

__asc_pselect6_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 413: pselect6_time64
   movl $413, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret