.section .text
.global __asc_timerfd_gettime64

__asc_timerfd_gettime64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 410: timerfd_gettime64
   movl $410, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret