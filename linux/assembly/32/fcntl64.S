.section .text
.global __asc_fcntl64

__asc_fcntl64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 221: fcntl64
   movl $221, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret