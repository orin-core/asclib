.section .text
.global __asc_sched_setattr

__asc_sched_setattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 351: sched_setattr
   movl $351, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret