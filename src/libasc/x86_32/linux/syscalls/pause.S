.section .text
.global __asc_pause

__asc_pause:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 29: pause
   movl $29, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret