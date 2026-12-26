.section .text
.global __asc_timerfd_settime

__asc_timerfd_settime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 325: timerfd_settime
   movl $325, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret