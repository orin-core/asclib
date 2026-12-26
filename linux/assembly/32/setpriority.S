.section .text
.global __asc_setpriority

__asc_setpriority:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 97: setpriority
   movl $97, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret