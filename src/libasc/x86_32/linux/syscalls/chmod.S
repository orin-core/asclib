.section .text
.global __asc_chmod

__asc_chmod:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 15: chmod
   movl $15, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret