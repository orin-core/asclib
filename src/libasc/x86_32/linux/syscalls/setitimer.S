.section .text
.global __asc_setitimer

__asc_setitimer:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 104: setitimer
   movl $104, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret