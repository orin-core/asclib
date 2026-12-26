.section .text
.global __asc_sigsuspend

__asc_sigsuspend:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 72: sigsuspend
   movl $72, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret