.section .text
.global __asc_idle

__asc_idle:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 112: idle
   movl $112, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret