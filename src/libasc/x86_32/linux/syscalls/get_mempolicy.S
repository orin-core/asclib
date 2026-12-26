.section .text
.global __asc_get_mempolicy

__asc_get_mempolicy:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 275: get_mempolicy
   movl $275, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret