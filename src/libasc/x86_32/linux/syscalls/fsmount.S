.section .text
.global __asc_fsmount

__asc_fsmount:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 432: fsmount
   movl $432, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret