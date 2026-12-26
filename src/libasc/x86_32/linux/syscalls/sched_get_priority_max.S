.section .text
.global __asc_sched_get_priority_max

__asc_sched_get_priority_max:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 159: sched_get_priority_max
   movl $159, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret