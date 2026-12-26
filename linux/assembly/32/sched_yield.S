.section .text
.global __asc_sched_yield

__asc_sched_yield:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 158: sched_yield
   movl $158, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret