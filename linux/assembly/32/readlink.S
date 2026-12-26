.section .text
.global __asc_readlink

__asc_readlink:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 85: readlink
   movl $85, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret