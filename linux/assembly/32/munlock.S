.section .text
.global __asc_munlock

__asc_munlock:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 151: munlock
   movl $151, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret