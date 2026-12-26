.section .text
.global __asc_listxattrat

__asc_listxattrat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 465: listxattrat
   movl $465, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret