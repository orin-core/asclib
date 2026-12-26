.section .text
.global __asc_renameat2

__asc_renameat2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 353: renameat2
   movl $353, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret