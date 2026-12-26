.section .text
.global __asc_recvmmsg

__asc_recvmmsg:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 337: recvmmsg
   movl $337, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret