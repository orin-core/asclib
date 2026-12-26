.section .text
.global __asc_setfsuid32

__asc_setfsuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 215: setfsuid32
   movl $215, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret