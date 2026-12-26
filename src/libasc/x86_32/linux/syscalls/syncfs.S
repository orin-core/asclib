.section .text
.global __asc_syncfs

__asc_syncfs:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 344: syncfs
   movl $344, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret