.section .text
.global __asc_sched_setparam

__asc_sched_setparam:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 154: sched_setparam
   movl $154, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret