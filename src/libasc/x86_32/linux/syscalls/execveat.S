.section .text
.global __asc_execveat

__asc_execveat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 358: execveat
   movl $358, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret