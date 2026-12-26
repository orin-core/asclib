.section .text
.global __asc_readv

__asc_readv:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 145: readv
   movl $145, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret