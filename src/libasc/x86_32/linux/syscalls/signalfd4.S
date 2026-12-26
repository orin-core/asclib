.section .text
.global __asc_signalfd4

__asc_signalfd4:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 327: signalfd4
   movl $327, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret