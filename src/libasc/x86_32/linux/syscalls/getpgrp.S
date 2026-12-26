.section .text
.global __asc_getpgrp

__asc_getpgrp:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 65: getpgrp
   movl $65, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret