.section .text
.global __asc_timerfd_settime64

__asc_timerfd_settime64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 411: timerfd_settime64
   movl $411, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret