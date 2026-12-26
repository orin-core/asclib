.section .text
.global __asc_mremap

__asc_mremap:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 163: mremap
   movl $163, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret