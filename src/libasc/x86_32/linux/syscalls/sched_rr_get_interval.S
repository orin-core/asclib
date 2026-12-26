.section .text
.global __asc_sched_rr_get_interval

__asc_sched_rr_get_interval:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 161: sched_rr_get_interval
   movl $161, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret