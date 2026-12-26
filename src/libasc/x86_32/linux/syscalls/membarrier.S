.section .text
.global __asc_membarrier

__asc_membarrier:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 375: membarrier
   movl $375, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret