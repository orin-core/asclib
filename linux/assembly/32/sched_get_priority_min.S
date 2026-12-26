.section .text
.global __asc_sched_get_priority_min

__asc_sched_get_priority_min:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 160: sched_get_priority_min
   movl $160, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret