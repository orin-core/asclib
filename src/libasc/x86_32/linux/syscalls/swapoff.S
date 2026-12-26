.section .text
.global __asc_swapoff

__asc_swapoff:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 115: swapoff
   movl $115, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret