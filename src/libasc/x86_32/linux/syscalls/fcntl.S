.section .text
.global __asc_fcntl

__asc_fcntl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 55: fcntl
   movl $55, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret