.section .text
.global __asc_setuid

__asc_setuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 23: setuid
   movl $23, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret