.section .text
.global __asc_creat

__asc_creat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 8: creat
   movl $8, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret