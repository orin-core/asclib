.section .text
.global __asc_setrlimit

__asc_setrlimit:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 75: setrlimit
   movl $75, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret