.section .text
.global __asc_oldstat

__asc_oldstat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 18: oldstat
   movl $18, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret