.section .text
.global __asc_recvmmsg_time64

__asc_recvmmsg_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 417: recvmmsg_time64
   movl $417, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret