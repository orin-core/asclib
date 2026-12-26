.section .text
.global __asc_msgget

__asc_msgget:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 399: msgget
   movl $399, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret