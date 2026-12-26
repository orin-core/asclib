.section .text
.global __asc_clock_getres

__asc_clock_getres:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 266: clock_getres
   movl $266, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret