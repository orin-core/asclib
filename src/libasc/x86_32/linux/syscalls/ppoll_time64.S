.section .text
.global __asc_ppoll_time64

__asc_ppoll_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 414: ppoll_time64
   movl $414, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret