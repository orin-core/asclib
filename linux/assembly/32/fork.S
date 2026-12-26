.section .text
.global __asc_fork

__asc_fork:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 2: fork
   movl $2, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret