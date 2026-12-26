.section .text
.global __asc_set_mempolicy

__asc_set_mempolicy:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 276: set_mempolicy
   movl $276, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret