.section .text
.global __asc_timerfd_gettime

__asc_timerfd_gettime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 326: timerfd_gettime
   movl $326, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret