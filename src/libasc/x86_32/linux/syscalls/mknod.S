.section .text
.global __asc_mknod

__asc_mknod:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 14: mknod
   movl $14, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret