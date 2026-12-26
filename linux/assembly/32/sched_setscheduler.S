.section .text
.global __asc_sched_setscheduler

__asc_sched_setscheduler:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 156: sched_setscheduler
   movl $156, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret