.section .text
.global __asc_fchmodat2

__asc_fchmodat2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 452: fchmodat2
   movl $452, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret