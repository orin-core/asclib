.section .text
.global __asc_timerfd_create

__asc_timerfd_create:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 322: timerfd_create
   movl $322, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret