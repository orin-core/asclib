.section .text
.global __asc_alarm

__asc_alarm:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 27: alarm
   movl $27, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret