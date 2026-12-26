.section .text
.global __asc_recvfrom

__asc_recvfrom:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 371: recvfrom
   movl $371, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret