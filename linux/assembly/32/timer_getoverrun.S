.section .text
.global __asc_timer_getoverrun

__asc_timer_getoverrun:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 262: timer_getoverrun
   movl $262, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret