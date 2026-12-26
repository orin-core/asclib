.section .text
.global __asc_recvmsg

__asc_recvmsg:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 372: recvmsg
   movl $372, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret