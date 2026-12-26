.section .text
.global __asc_getuid32

__asc_getuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 199: getuid32
   movl $199, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret