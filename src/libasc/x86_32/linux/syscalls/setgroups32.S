.section .text
.global __asc_setgroups32

__asc_setgroups32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 206: setgroups32
   movl $206, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret