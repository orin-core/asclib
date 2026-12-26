.section .text
.global __asc_sched_getscheduler

__asc_sched_getscheduler:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 157: sched_getscheduler
   movl $157, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret