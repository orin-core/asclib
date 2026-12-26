.section .text
.global __asc_sched_getattr

__asc_sched_getattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 352: sched_getattr
   movl $352, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret