.section .text
.global __asc_getitimer

__asc_getitimer:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 105: getitimer
   movl $105, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret