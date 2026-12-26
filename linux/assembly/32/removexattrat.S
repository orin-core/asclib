.section .text
.global __asc_removexattrat

__asc_removexattrat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 466: removexattrat
   movl $466, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret