.section .text
.global __asc_rmdir

__asc_rmdir:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 40: rmdir
   movl $40, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret