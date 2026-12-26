.section .text
.global __asc_statfs64

__asc_statfs64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 268: statfs64
   movl $268, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret