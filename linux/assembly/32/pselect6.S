.section .text
.global __asc_pselect6

__asc_pselect6:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 308: pselect6
   movl $308, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret