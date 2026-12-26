.section .text
.global __asc_getsockname

__asc_getsockname:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 367: getsockname
   movl $367, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret