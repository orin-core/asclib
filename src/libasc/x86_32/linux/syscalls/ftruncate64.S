.section .text
.global __asc_ftruncate64

__asc_ftruncate64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 194: ftruncate64
   movl $194, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret