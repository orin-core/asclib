.section .text
.global __asc_setgroups

__asc_setgroups:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 81: setgroups
   movl $81, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret