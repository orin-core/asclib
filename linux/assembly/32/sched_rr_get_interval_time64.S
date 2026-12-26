.section .text
.global __asc_sched_rr_get_interval_time64

__asc_sched_rr_get_interval_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 423: sched_rr_get_interval_time64
   movl $423, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret