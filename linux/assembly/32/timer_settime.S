.section .text
.global __asc_timer_settime

__asc_timer_settime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 260: timer_settime
   movl $260, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret