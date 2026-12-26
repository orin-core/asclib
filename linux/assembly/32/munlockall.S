.section .text
.global __asc_munlockall

__asc_munlockall:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 153: munlockall
   movl $153, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret