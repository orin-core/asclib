.section .text
.global __asc_getpeername

__asc_getpeername:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 368: getpeername
   movl $368, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret