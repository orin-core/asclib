.section .text
.global __asc_setuid32

__asc_setuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 213: setuid32
   movl $213, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret