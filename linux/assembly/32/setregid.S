.section .text
.global __asc_setregid

__asc_setregid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 71: setregid
   movl $71, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret