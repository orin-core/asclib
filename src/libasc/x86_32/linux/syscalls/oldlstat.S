.section .text
.global __asc_oldlstat

__asc_oldlstat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 84: oldlstat
   movl $84, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret